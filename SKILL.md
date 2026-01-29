---
name: n8n
description: n8n workflow management via REST API. List, create, update, and execute workflows on n8n.junsuzuki.group.
---

# n8n Workflow Management

Manage n8n workflows via REST API.

## Configuration

API credentials are stored in `~/.clawdbot/n8n-config.json`:
```json
{
  "apiUrl": "https://n8n.junsuzuki.group/api/v1",
  "apiKey": "YOUR_API_KEY_HERE"
}
```

## API Endpoints

### List Workflows
```bash
curl -X GET '{apiUrl}/workflows' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}'
```

Query parameters:
- `active=true` - Only active workflows
- `id={workflowId}` - Get specific workflow

### Get Workflow
```bash
curl -X GET '{apiUrl}/workflows/{workflowId}' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}'
```

### Create Workflow
```bash
curl -X POST '{apiUrl}/workflows' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}' \
  -H 'Content-Type: application/json' \
  -d '{
    "name": "Workflow Name",
    "nodes": [],
    "connections": {},
    "settings": {}
  }'
```

### Update Workflow
```bash
curl -X PATCH '{apiUrl}/workflows/{workflowId}' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}' \
  -H 'Content-Type: application/json' \
  -d '{
    "name": "Updated Name",
    "nodes": [...],
    "connections": {...}
  }'
```

### Execute Workflow
```bash
curl -X POST '{apiUrl}/workflows/{workflowId}/execute' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}'
```

### Delete Workflow
```bash
curl -X DELETE '{apiUrl}/workflows/{workflowId}' \
  -H 'accept: application/json' \
  -H 'X-N8N-API-KEY: {apiKey}'
```

## Workflow Object Structure

```json
{
  "id": "workflowId",
  "name": "Workflow Name",
  "active": true,
  "nodes": [
    {
      "id": "node-id",
      "name": "Node Name",
      "type": "n8n-nodes-base.nodeType",
      "position": [x, y],
      "parameters": {}
    }
  ],
  "connections": {},
  "settings": {
    "executionOrder": "v1"
  }
}
```

## Common Node Types

- `@n8n/n8n-nodes-langchain.chatTrigger` - Chat trigger
- `@n8n/n8n-nodes-langchain.agent` - AI agent
- `n8n-nodes-base.webhook` - Webhook trigger
- `n8n-nodes-base.httpRequest` - HTTP request
- `n8n-nodes-base.setCode` - Code execution

## Usage Examples

### List all active workflows
Use the List Workflows endpoint with `active=true` parameter.

### Create a simple webhook workflow
Create a workflow with a webhook trigger and HTTP request node using the Create Workflow endpoint.

### Update workflow name
Use the Update Workflow endpoint with the workflow ID and new name.

## Notes

- Always include `X-N8N-API-KEY` header
- API returns JSON responses
- Workflow IDs are required for update/delete/execute operations
- Test workflows in n8n UI before managing via API
