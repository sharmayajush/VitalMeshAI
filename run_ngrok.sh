#!/bin/bash

# Define paths
ENV_FILE="po-adk-python/.env"
NGROK_BIN="./ngrok"

echo "=========================================================="
echo "          VitalMesh - Phase 1 Ngrok Deployment"
echo "=========================================================="

if [ ! -f "$NGROK_BIN" ]; then
    echo "Downloading ngrok..."
    curl -sSLO https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.tgz
    tar -xvzf ngrok-v3-stable-linux-amd64.tgz
    rm ngrok-v3-stable-linux-amd64.tgz
fi

# Ensure user has added auth token
if ! "$NGROK_BIN" config check > /dev/null 2>&1; then
    echo "⚠️ Ngrok is not configured with an Auth Token!"
    echo "Please get your free token from https://dashboard.ngrok.com"
    echo "Run: ./ngrok config add-authtoken <YOUR_TOKEN>"
    echo "Then run this script again."
    exit 1
fi

echo "1. Commenting out localhost variables in .env..."
sed -i 's/^HEALTHCARE_AGENT_URL/#HEALTHCARE_AGENT_URL/g' "$ENV_FILE"
sed -i 's/^GENERAL_AGENT_URL/#GENERAL_AGENT_URL/g' "$ENV_FILE"
sed -i 's/^ORCHESTRATOR_URL/#ORCHESTRATOR_URL/g' "$ENV_FILE"

# Stop existing processes
echo "2. Stopping any existing background servers..."
pkill -f "honcho"
pkill -f "fastapi"
pkill -f "ngrok http 8003"
sleep 2

echo "3. Starting ngrok tunnel on port 8003..."
nohup "$NGROK_BIN" http 8003 > ngrok.log 2>&1 &
sleep 3 # Give ngrok time to connect

# Get the public URL from the local ngrok API
NGROK_URL=$(curl -s http://127.0.0.1:4040/api/tunnels | python3 -c "import sys, json; print(json.load(sys.stdin)['tunnels'][0]['public_url'])" 2>/dev/null)

if [ -z "$NGROK_URL" ]; then
    echo "❌ Failed to get ngrok URL. Check ngrok.log"
    exit 1
fi

echo "✅ Ngrok Tunnel Established: $NGROK_URL"

echo "4. Injecting BASE_URL into .env..."
# Remove any existing BASE_URL lines
sed -i '/^BASE_URL=/d' "$ENV_FILE"
# Append new BASE_URL
echo "BASE_URL=$NGROK_URL" >> "$ENV_FILE"

echo "5. Starting VitalMesh Servers (MCP + ADK Mesh)..."
./start_servers.sh

echo ""
echo "🎉 DEPLOYMENT COMPLETE!"
echo "Your Orchestrator Agent Card is live at: $NGROK_URL/.well-known/agent-card.json"
echo ""
echo "Next Steps for the Hackathon:"
echo "1. Log into the Prompt Opinion Workspace"
echo "2. Go to Marketplace -> Add Agent"
echo "3. Paste your URL: $NGROK_URL"
echo "4. Record your demo!"
