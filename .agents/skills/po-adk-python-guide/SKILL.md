---
name: Prompt Opinion ADK Python Toolkit
description: Explains the structure of the po-adk-python repository, how A2A agents are built using Google ADK, how FHIR context is passed securely, and how to write new tools.
---

# po-adk-python Development Guide

The `po-adk-python` repository is a starter kit for building standalone **AFA** (Agent-to-Agent) endpoints specifically tuned for healthcare, built on top of the **Google Agent Development Kit (ADK)**. 

Unlike the MCP repo which provides single "tools" to a central agent, this repo exposes **full, autonomous agents** that handle their own logic, tools, and message-passing protocols before returning a final answer.

## 1. Top-Level Structure
This is a monorepo containing three reference agents and a single shared library:
- `/healthcare_agent`: A FHIR-connected clinical assistant. Requires FHIR credentials.
- `/general_agent`: A general-purpose assistant demonstrating offline tools. Does not use FHIR.
- `/orchestrator`: A router agent that delegates queries to the other two agents directly using ADK's sub-agent router (`AgentTool`).
- `/shared`: The core library. Provides the `extract_fhir_context` hook, the `create_a2a_app` factory, and shared FHIR tools.

## 2. Anatomy of an Agent
Each agent (e.g., `healthcare_agent`) is defined using two primary files:

### `agent.py` — The Intelligence
This file defines the LLM model, the system instructions, and the tools the agent can use.
```python
from google.adk.agents import Agent
from shared.fhir_hook import extract_fhir_context
from shared.tools import my_custom_tool

root_agent = Agent(
    name="my_agent",
    model="gemini-2.5-flash",
    instruction="You are a clinical assistant...",
    tools=[my_custom_tool],
    
    # Crucial: This hook intercepts the A2A request from Prompt Opinion
    # and securely places fhir_token, fhir_url, and patient_id into 'session state'
    before_model_callback=extract_fhir_context,
)
```

### `app.py` — The A2A API Server
This file wraps the `root_agent` into an ASGI application using `create_a2a_app()` and generates the required `.well-known/agent-card.json`.
```python
from shared.app_factory import create_a2a_app
from .agent import root_agent

a2a_app = create_a2a_app(
    agent=root_agent,
    name="my_agent",
    url="http://localhost:8001",
    fhir_scopes=[{"name": "patient/Condition.rs", "required": True}],
    skills=[...]
)
# Start this using: uvicorn myPKG.app:a2a_app --port 8001
```

## 3. How to Write a New Tool
When building new tools, they must accept a `ToolContext` parameter as their final argument. Because of the `before_model_callback`, you do not pass FHIR tokens into the LLM prompt; you securely grab them from the session state in Python.

```python
from google.adk.tools import ToolContext
import requests

def get_care_team(tool_context: ToolContext) -> dict:
    """Returns the patient's care team members from the FHIR server."""
    
    # 1. Grab credentials securely from state
    patient_id = tool_context.state.get("patient_id")
    fhir_url = tool_context.state.get("fhir_url")
    fhir_token = tool_context.state.get("fhir_token")
    
    if not all([patient_id, fhir_url, fhir_token]):
        return {"error": "FHIR Context missing"}

    # 2. Make the standard FHIR API call
    headers = {
        "Authorization": f"Bearer {fhir_token}",
        "Accept": "application/fhir+json"
    }
    resp = requests.get(f"{fhir_url}/CareTeam?patient={patient_id}", headers=headers)
    
    return resp.json()
```

## 4. Key Takeaways for Prompt Opinion Integration
1. **Never mock the context**. In `po-adk-python`, the FHIR context (`fhirUrl`, `fhirToken`, `patientId`) travels entirely in the **A2A message metadata** passed from Prompt Opinion down to `requests.get()`.
2. **Security**: The `shared/middleware.py` intercepts incoming requests, validates `X-API-Key`, and drops any unauthorized calls before they ever hit the agent.
3. **Execution**: To run the entire stack locally for testing, run `honcho start` from the root directory, which will boot all three agents on ports 8001, 8002, and 8003.
