#!/bin/bash

# 1. Install Claude Code globally
echo "Installing Claude Code..."
npm install -g @anthropic-ai/claude-code

# 2. Create the .claude config folder
mkdir -p ~/.claude

# 3. Write basic settings.json
cat << 'EOF' > ~/.claude/settings.json
{
  "theme": "dark"
}
EOF

# 4. Set environment variables automatically in bashrc
# (Uses Codespace secret ANTHROPIC_AUTH_TOKEN if available, or fallback string)
cat << 'EOF' >> ~/.bashrc

# --- Claude Code OpenRouter Config ---
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_MODEL="openrouter/free"
export ANTHROPIC_API_KEY=""

# If ANTHROPIC_AUTH_TOKEN is not already set by Codespace secrets, set a default
if [ -z "$ANTHROPIC_AUTH_TOKEN" ]; then
    export ANTHROPIC_AUTH_TOKEN="sk-or-v1-YOUR_OPENROUTER_KEY"
fi
EOF

echo "Claude Code OpenRouter setup complete!"
