#!/bin/bash
source /home/yajush/Projects/VitalMeshAI/.venv/bin/activate
cd /home/yajush/Projects/VitalMeshAI/po-community-mcp/python
nohup fastapi dev main.py --port 8000 > mcp.log 2>&1 &
cd /home/yajush/Projects/VitalMeshAI/po-adk-python
nohup honcho start > honcho.log 2>&1 &
