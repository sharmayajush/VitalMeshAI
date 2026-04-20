---
name: VitalMesh Project Overview & Implementation Guide
description: Documentation mapping the VitalMesh AI architecture, completed milestones, and upcoming tasks for the Hackathon project.
---

# VitalMesh: Quantum-Safe Clinical Dispatch Mesh

This skill serves as the central source of truth for the VitalMesh project, preserving the context, architecture, and current execution state for any developer or AI agent resuming work on this codebase.

## 1. System Architecture
We are building a multi-agent system that dynamically maps clinical demand (Patient FHIR Records) directly to hospital supply (MCP Staff DB) in real-time. 

To ensure native compatibility with the Prompt Opinion platform, we utilize their official python toolkits instead of raw Golang:
*   **Target Frameworks**: `po-adk-python` for Agent-to-Agent (A2A) orchestration. `po-community-mcp` for the Hospital HR backend.
*   **LLM Provider**: Gemini 2.5 Flash (`GOOGLE_API_KEY` required).
*   **Agents**:
    *   **Clinical Triage Agent (CTA)**: Reads FHIR payloads, returns required medical specialty.
    *   **Staff Resource Agent (SRA)**: Queries external MCP HR servers, finds an "Available" clinician.
    *   **Routing Orchestrator (RO)**: Coordinates the CTA and SRA to map the patient to the clinician.
*   **Security (Phase 2)**: All A2A traffic will eventually be scrambled via Q-RAM Middleware using Post-Quantum Kyber ML-KEM encapsulation algorithms.

---

## 2. Completed Steps (Phase 1 Codebase)

The codebase for **Phase 1: Core Routing & Clinical Matching** is fully implemented.

1.  **Mock Data Generation**
    *   Created `data/mock_hr_db.json` with a fictional roster of hospital clinicians and their availability.
    *   Created `data/triage_payloads.json` containing an acute Myocardial Infarction FHIR Scenario.
2.  **MCP Server Setup**
    *   Created `po-community-mcp/python/tools/hr_dispatch_tool.py`.
    *   Registered `search_available_clinicians` tool in the `mcp_instance.py` FastMCP server.
3.  **ADK Agents Conversion**
    *   **Triage Agent**: Replaced `healthcare_agent/agent.py` to become the `clinical_triage_agent`.
    *   **Staff Agent**: Replaced `general_agent/agent.py` to become the `staff_agent`, injecting a custom tool that pings our MCP Server.
    *   **Orchestrator**: Overhauled `orchestrator/agent.py` to route logic sequentially from Triage -> Staff.
4.  **Test Script Creation**
    *   Generated `po-adk-python/test_phase1.py` to shoot HTTP requests via the A2A router using the mock FHIR bundle payload in the Context header.

---

## 3. Next Steps (To Finish Phase 1 Testing)

To fully validate Phase 1, the following remaining tasks must be executed manually:

1.  **Environment Variable Injection**
    *   Create a `.env` file inside `po-adk-python/`.
    *   It must contain `GOOGLE_API_KEY=[YOUR_KEY]`, `LOG_FULL_PAYLOAD=true`, and port definitions (`HEALTHCARE_AGENT_URL`, `GENERAL_AGENT_URL`, `ORCHESTRATOR_URL`).
2.  **Boot the MCP Hub**
    *   In terminal 1: `cd po-community-mcp/python`
    *   Run `python main.py` so the Staff Agent has something to ping on port 8000.
3.  **Boot the ADK Mesh**
    *   In terminal 2: `cd po-adk-python`
    *   Run `honcho start` to simultaneously boot the Orchestrator, Staff Agent, and Triage Agent.
4.  **Execute the Test Script**
    *   In terminal 3: `python test_phase1.py`
    *   Verify the script outputs `[SUCCESS] Pipeline correctly invoked Triage -> Staff Agents`.

*(Once Phase 1 is tested completely, we will re-inject `qram_middleware.py` and resume Phase 2).*

