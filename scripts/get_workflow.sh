#!/bin/bash
# Get specific n8n workflow
# Usage: ./get_workflow.sh <workflow_id>

CONFIG_FILE="$HOME/.clawdbot/n8n-config.json"

if [ -z "$1" ]; then
    echo "Usage: $0 <workflow_id>"
    exit 1
fi

WORKFLOW_ID="$1"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Error: Config file not found: $CONFIG_FILE"
    exit 1
fi

API_URL=$(jq -r '.apiUrl' "$CONFIG_FILE")
API_KEY=$(jq -r '.apiKey' "$CONFIG_FILE")

curl -s -X GET "${API_URL}/workflows/${WORKFLOW_ID}" \
    -H 'accept: application/json' \
    -H "X-N8N-API-KEY: $API_KEY" | jq '.'
