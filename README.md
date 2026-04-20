> [!IMPORTANT]
> **🚨 PROJECT PIVOT NOTICE:** We have officially pivoted the Hackathon project from the ClaimRescue AI concept to the **VitalMesh AI**.
> 
> **👉 To check the absolute latest current status of development, architecture, and what has been completed, you MUST read the live execution document here: [.agents/skills/VitalMesh-project-overview/SKILL.md](.agents/skills/VitalMesh-project-overview/SKILL.md)**

# VitalMesh AI

An advanced multi-agent healthcare coordination system built using the **Google ADK** and the **Model Context Protocol (MCP)**. This system automates the routing of critical patients to the correct medical specialists using live FHIR data triage and real-time Hospital HR availability polling.

---

## 🏗 System Architecture

The VitalMesh relies on a three-agent "mesh" network:

1. **Routing Orchestrator (`orchestrator/agent.py`)** 
   - The central nervous system. It receives dispatch requests containing patient FHIR context securely injected via SHARP (`fhir-context`).
   - Delegates work dynamically to the appropriate sub-agents.
2. **Clinical Triage Agent (`healthcare_agent/agent.py`)**
   - Securely reads FHIR `Condition` and `Observation` records.
   - Diagnoses the required medical specialty (e.g. Cardiology, Neurology) based on acute symptoms.
3. **Staff Resource Agent (`general_agent/agent.py`)**
   - Operates completely outside of the patient context.
   - Given a required specialty, it uses the locally running `po-community-mcp` server to query the (`mock_hr_db.json`) HR database and lock in an *Available* specialist.

---

## ⚙️ Environment Variables `.env` setup

To run the system, you must configure your `.env` files.

### 1. ADK Agent `.env`
Create a `.env` file in the `po-adk-python` root directory.
```ini
# MUST provide your Gemini API key (Provided by Hackathon Organizers)
GOOGLE_API_KEY=AIzaSy...your-key-here...

# Enables verbose logging for FHIR Context mapping
LOG_FULL_PAYLOAD=true
LOG_HOOK_RAW_OBJECTS=false

# Local URLs for the Agents (Honcho default ports)
HEALTHCARE_AGENT_URL=http://localhost:8001
GENERAL_AGENT_URL=http://localhost:8002
ORCHESTRATOR_URL=http://localhost:8003

# API Key security for a2a requests 
# (Currently disabled in app.py for local development, but required in Production)
# API_KEYS=your-production-secret
```

### 2. MCP Server Configuration
For `po-community-mcp`, it runs out of the box locally on port **8000** for the Streamable HTTP `/mcp` endpoint.

---

## 🚀 How to Run the Code

You need two combined processes running to boot the full infrastructure.

### Terminal 1: Start the MCP Server
This boots the local Python FastMCP server which exposes the HR database tools.
```bash
cd po-community-mcp/python
# If you don't have the dependencies: pip install -r requirements.txt
fastapi dev main.py --port 8000
```

### Terminal 2: Start the Agent Mesh
This uses `honcho` to boot all three agents (Orchestrator, Triage, and Staff) simultaneously on ports 8001, 8002, and 8003.
```bash
cd po-adk-python
# If you don't have the dependencies: pip install -r requirements.txt
honcho start
```

---

## 🧪 Testing Phase 1 (End-to-End Mock)

Once both the MCP Server (Terminal 1) and the Agent Mesh (Terminal 2) are running, you can run the localized end-to-end integration test.

Open a third terminal:
```bash
cd po-adk-python
python test_phase1.py
```

**What happens during the test?**
1. The test script simulates an incoming A2A `message/send` payload to the Orchestrator, bundled with a mock FHIR payload (representing an acute Myocardial Infarction from `data/triage_payloads.json`).
2. The Orchestrator extracts the FHIR SHARP context without putting it in the LLM prompt.
3. The Orchestrator delegates to the Clinical Triage Agent.
4. The Triage Agent reads the FHIR condition ("Myocardial infarction") and decides "Cardiology" is required.
5. The Orchestrator delegates to the Staff Resource Agent with the instruction: "Find a Cardiology doctor".
6. The Staff Resource agent queries the running `po-community-mcp` server.
7. The MCP server reads `data/mock_hr_db.json` and finds `Dr. Sarah Chen`.
8. The final result is returned to your terminal in a single HTTP response!

---

## 📝 Roadmap for Phase 2: Quantum-Safe Security (Pending)
Once Phase 1 is thoroughly tested and demonstrated to work, Phase 2 will involve re-injecting `qram_middleware.py` back into the fastAPI stack. This utilizes `liboqs-python` to establish ML-KEM post-quantum cryptographic security on all agent-to-agent and prompt-opinion communications.

