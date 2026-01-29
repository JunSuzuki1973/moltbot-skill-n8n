#!/bin/bash
# List n8n workflows
# Usage: ./list_workflows.sh [active|all]

CONFIG_FILE="$HOME/.clawdbot/n8n-config.json"
FILTER="${1:-active}"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Error: Config file not found: $CONFIG_FILE"
    exit 1
fi

API_URL=$(jq -r '.apiUrl' "$CONFIG_FILE")
API_KEY=$(jq -r '.apiKey' "$CONFIG_FILE")

if [ "$FILTER" = "active" ]; then
    QUERY_PARAM="?active=true"
elif [ "$FILTER" = "all" ]; then
    QUERY_PARAM=""
else
    echo "Usage: $0 [active|all]"
    exit 1
fi

curl -s -X GET "${API_URL}/workflows${QUERY_PARAM}" \
    -H 'accept: application/json' \
    -H "X-N8N-API-KEY: $API_KEY" | jq '.'
