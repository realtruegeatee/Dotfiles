#!/bin/bash

echo "=== Starting Codespace Setup ==="

# 1. Force load NVM into the environment
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
fi

# 2. Ensure Node.js 22 is installed and active
if command -v nvm &> /dev/null; then
    echo "Installing/activating Node 22 via NVM..."
    nvm install 22
    nvm use 22
    nvm alias default 22
else
    echo "NVM not found, attempting fallback to 'n'..."
    sudo npm install -g n
    sudo n 22
fi

# 3. Install Claude Code globally
echo "Installing Claude Code..."
npm install -g @anthropic-ai/claude-code

# 4. Create local .claude configuration
mkdir -p ~/.claude
cat << 'EOF' > ~/.claude/settings.json
{
  "theme": "dark"
}
EOF

# 5. Append environment variables to .bashrc for all shell sessions
cat << 'EOF' >> ~/.bashrc

# --- Node 22 Environment ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 22 > /dev/null 2>&1

# --- Claude Code + OpenRouter Config ---
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_MODEL="openrouter/free"

# Mirrors Codespace Secret ANTHROPIC_AUTH_TOKEN to ANTHROPIC_API_KEY
# (Claude Code CLI expects both headers when making requests)
if [ -n "$ANTHROPIC_AUTH_TOKEN" ]; then
    export ANTHROPIC_API_KEY="$ANTHROPIC_AUTH_TOKEN"
fi
EOF

echo "=== Setup Completed Successfully ==="
