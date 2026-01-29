#!/bin/bash
# Update n8n workflow from JSON file
# Usage: ./update_workflow.sh <workflow_id> <workflow.json>

CONFIG_FILE="$HOME/.clawdbot/n8n-config.json"

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: $0 <workflow_id> <workflow.json>"
    exit 1
fi

WORKFLOW_ID="$1"
WORKFLOW_FILE="$2"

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

curl -s -X PATCH "${API_URL}/workflows/${WORKFLOW_ID}" \
    -H 'accept: application/json' \
    -H "X-N8N-API-KEY: $API_KEY" \
    -H 'Content-Type: application/json' \
    -d @"$WORKFLOW_FILE" | jq '.'
