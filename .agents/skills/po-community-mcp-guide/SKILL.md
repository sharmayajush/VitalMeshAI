---
name: Prompt Opinion Community MCP Toolkit
description: Explains the structure of the po-community-mcp repository, how SHARP context is handled, and how to write new tools for the Python and TypeScript MCP servers.
---

# po-community-mcp Development Guide

The `po-community-mcp` repository provides starter templates (in Python and TypeScript) to build Model Context Protocol (MCP) servers tailored for healthcare Data. It specifically integrates **SHARP** (Secure Healthcare API Rendering Protocol / Context Propagation) which allows the secure passing of FHIR credentials directly out of the Prompt Opinion Platform. 

When generating or editing tools for this repository, you should generally follow these established patterns:

## 1. Top-Level Directory
- `/python`: A FastAPI + FastMCP based server.
- `/typescript`: A Node.js based MCP server.
- Both expose an MCP endpoint on HTTP that LLMs can negotiate with.

## 2. Python Server Structure
The Python server uses `FastMCP`.
*   **`main.py`**: The FastAPI application entrypoint that mounts the FastMCP server.
*   **`mcp_instance.py`**: Instantiates local FastMCP, patches the capabilities to support the `"ai.promptopinion/fhir-context"` SHARP extension, and explicitly registers all tools.
*   **`tools/`**: A directory where each specific LLM tool gets its own Python file.

### How to Add a New Python Tool
1. **Create the Logic**: Create a new file like `tools/my_new_tool.py`. Define an `async def` function that incorporates context.
   ```python
   from typing import Annotated
   from pydantic import Field
   from mcp.server.fastmcp import Context
   from fhir_client import FhirClient
   from fhir_utilities import get_fhir_context, get_patient_id_if_context_exists

   async def my_new_tool(
       # Define normal LLM arguments
       my_arg: Annotated[str, Field(description="Sample argument")],
       
       # Pass FastMCP context (this is how you access FHIR securely)
       ctx: Context = None, 
   ) -> str:
       
       # 1. Access the injected SHARP Context
       fhir_context = get_fhir_context(ctx)
       # 2. Extract standard FHIR data
       patientId = get_patient_id_if_context_exists(ctx)
       
       # 3. Use the built-in FHIR Client
       fhir_client = FhirClient(base_url=fhir_context.url, token=fhir_context.token)
       
       result = await fhir_client.read(f"Patient/{patientId}")
       return f"Done: {result}"
   ```

2. **Register the Tool**: Open `mcp_instance.py` and register your new tool using the standard decorator.
   ```python
   from tools.my_new_tool import my_new_tool

   # Register right underneath the existing ones
   mcp.tool(name="MyNewTool", description="What it does...")(my_new_tool)
   ```

## 3. General Development Rules for this Repo
*   **Never parse raw headers manually**. Always use `fhir_utilities.py` helper functions like `get_fhir_context()` or `get_patient_id_if_context_exists()` because Prompt Opinion injects the SHARP context automatically as metadata through the MCP layer.
*   **Responses**: Try to wrap textual answers in standard helper functions (like Python's `create_text_response` or standard string returns). 
*   **Running**: The Python application is typically run via `fastapi dev` or `uvicorn main:app --reload` or Docker Compose at `http://localhost:55002/mcp`.
