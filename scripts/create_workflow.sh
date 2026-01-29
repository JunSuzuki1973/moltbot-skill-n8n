#!/bin/bash
# Create n8n workflow from JSON file
# Usage: ./create_workflow.sh <workflow.json>

CONFIG_FILE="$HOME/.clawdbot/n8n-config.json"

if [ -z "$1" ]; then
    echo "Usage: $0 <workflow.json>"
    exit 1
fi

WORKFLOW_FILE="$1"

if [ ! -f "$WORKFLOW_FILE" ]; then
    echo "Error: Workflow file not found: $WORKFLOW_FILE"
    exit 1
fi

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Error: Config file not found: $CONFIG_FILE"
    exit 1
fi

API_URL=$(jq -r '.apiUrl' "$CONFIG_FILE")
API_KEY=$(jq -r '.apiKey' "$CONFIG_FILE")

curl -s -X POST "${API_URL}/workflows" \
    -H 'accept: application/json' \
    -H "X-N8N-API-KEY: $API_KEY" \
    -H 'Content-Type: application/json' \
    -d @"$WORKFLOW_FILE" | jq '.'
