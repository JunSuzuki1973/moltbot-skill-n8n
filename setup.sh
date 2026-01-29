#!/bin/bash
# n8n Skill Setup Script for Moltbot

set -e

echo "🚀 n8n Skill Setup for Moltbot"
echo "=============================="
echo ""

# Check if config file exists
CONFIG_FILE="$HOME/.clawdbot/n8n-config.json"

if [ -f "$CONFIG_FILE" ]; then
    echo "⚠️  Config file already exists: $CONFIG_FILE"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Setup cancelled."
        exit 0
    fi
fi

# Get n8n API URL
echo "📝 Enter your n8n API details:"
echo ""
read -p "n8n API URL (e.g., https://n8n.example.com/api/v1): " API_URL
read -p "n8n API Key: " API_KEY

# Validate inputs
if [ -z "$API_URL" ] || [ -z "$API_KEY" ]; then
    echo "❌ Error: API URL and API Key are required"
    exit 1
fi

# Create config directory
mkdir -p "$HOME/.clawdbot"

# Create config file
cat > "$CONFIG_FILE" << EOF
{
  "apiUrl": "$API_URL",
  "apiKey": "$API_KEY"
}
EOF

echo ""
echo "✅ Configuration saved to: $CONFIG_FILE"
echo ""
echo "🧪 Testing connection..."

# Test connection
if curl -s -f "${API_URL}/workflows?active=true" \
    -H 'accept: application/json' \
    -H "X-N8N-API-KEY: $API_KEY" > /dev/null; then
    echo "✅ Connection successful!"
else
    echo "❌ Connection failed. Please check your API URL and key."
    echo "   You can manually update: $CONFIG_FILE"
    exit 1
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "You can now use the n8n skill:"
echo "  ~/.clawdbot/skills/n8n/scripts/list_workflows.sh active"
echo ""
