# n8n Workflow Management Skill for Moltbot

Manage n8n workflows via REST API directly from Moltbot.

## Features

- ✅ List workflows (active/all)
- ✅ Get specific workflow details
- ✅ Create new workflows
- ✅ Update existing workflows
- ✅ Execute workflows
- ✅ Delete workflows

## Requirements

- Moltbot installed
- n8n instance (self-hosted or cloud)
- n8n API key
- `curl` and `jq` installed

## Installation

### 1. Copy the skill to your Moltbot skills directory

```bash
git clone https://github.com/YOUR_USERNAME/moltbot-skill-n8n.git ~/.clawdbot/skills/n8n
```

Or manually copy:
```bash
mkdir -p ~/.clawdbot/skills/n8n
# Copy SKILL.md and scripts/ to ~/.clawdbot/skills/n8n/
```

### 2. Configure your n8n API credentials

Create the configuration file:

```bash
mkdir -p ~/.clawdbot
cat > ~/.clawdbot/n8n-config.json << 'EOF'
{
  "apiUrl": "https://your-n8n-instance.com/api/v1",
  "apiKey": "YOUR_N8N_API_KEY_HERE"
}
EOF
```

Replace:
- `https://your-n8n-instance.com/api/v1` with your n8n API URL
- `YOUR_N8N_API_KEY_HERE` with your n8n API key

### 3. Get your n8n API key

1. Log in to your n8n instance
2. Go to **Settings** > **n8n API**
3. Click **Create an API key**
4. Copy the API key
5. Paste it into `~/.clawdbot/n8n-config.json`

### 4. Test the installation

```bash
~/.clawdbot/skills/n8n/scripts/list_workflows.sh active
```

You should see a list of your active workflows.

## Usage

### List all active workflows

```bash
~/.clawdbot/skills/n8n/scripts/list_workflows.sh active
```

### List all workflows (including inactive)

```bash
~/.clawdbot/skills/n8n/scripts/list_workflows.sh all
```

### Get a specific workflow

```bash
~/.clawdbot/skills/n8n/scripts/get_workflow.sh WORKFLOW_ID
```

Example:
```bash
~/.clawdbot/skills/n8n/scripts/get_workflow.sh 7vceyHTUenFih9mP
```

### Create a new workflow

First, create a workflow JSON file:

```json
{
  "name": "My New Workflow",
  "nodes": [],
  "connections": {},
  "settings": {
    "executionOrder": "v1"
  }
}
```

Then create it:

```bash
~/.clawdbot/skills/n8n/scripts/create_workflow.sh workflow.json
```

### Update a workflow

```bash
~/.clawdbot/skills/n8n/scripts/update_workflow.sh WORKFLOW_ID workflow.json
```

### Execute a workflow

```bash
~/.clawdbot/skills/n8n/scripts/execute_workflow.sh WORKFLOW_ID
```

### Delete a workflow

```bash
curl -X DELETE "https://your-n8n-instance.com/api/v1/workflows/WORKFLOW_ID" \
  -H "accept: application/json" \
  -H "X-N8N-API-KEY: YOUR_API_KEY"
```

## Available Scripts

| Script | Description |
|--------|-------------|
| `list_workflows.sh` | List workflows (active/all) |
| `get_workflow.sh` | Get specific workflow details |
| `create_workflow.sh` | Create new workflow from JSON |
| `update_workflow.sh` | Update existing workflow |
| `execute_workflow.sh` | Execute a workflow |

## Workflow JSON Structure

```json
{
  "id": "workflow-id",
  "name": "Workflow Name",
  "active": true,
  "nodes": [
    {
      "id": "unique-node-id",
      "name": "Node Name",
      "type": "n8n-nodes-base.nodeType",
      "position": [x, y],
      "parameters": {},
      "typeVersion": 1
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
- `n8n-nodes-base.if` - Conditional logic

## Troubleshooting

### "Config file not found" error

Make sure `~/.clawdbot/n8n-config.json` exists with valid JSON.

### "Unauthorized" error

Check that your API key is correct and has sufficient permissions.

### "jq: command not found" error

Install `jq`:

```bash
# Ubuntu/Debian
sudo apt-get install jq

# macOS
brew install jq

# Arch Linux
sudo pacman -S jq
```

## API Reference

For more information about n8n API, see:
- [n8n API Documentation](https://docs.n8n.io/api/)
- [n8n API Reference](https://docs.n8n.io/api/api-reference/)

## License

MIT

## Contributing

Contributions are welcome! Feel free to open issues or pull requests.

## Author

Created by Jun Suzuki for the Moltbot community.

## See Also

- [Moltbot Documentation](https://docs.molt.bot)
- [n8n Documentation](https://docs.n8n.io)
- [n8n Community](https://community.n8n.io)
