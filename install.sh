#!/bin/bash

echo "=== Starting Codespace Setup ==="

# Force load NVM into the current script environment
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
fi

# Try installing Node 22 via NVM
if command -v nvm &> /dev/null; then
    echo "Installing Node 22 via NVM..."
    nvm install 22
    nvm use 22
    nvm alias default 22
else
    echo "NVM not found, attempting fallback to Node version manager..."
    # Fallback if NVM is missing/failing in non-interactive shell
    sudo npm install -g n
    sudo n 22
fi

# Verify Node version in current execution
echo "Current Node Version: $(node -v)"

# Install Claude Code
echo "Installing Claude Code..."
npm install -g @anthropic-ai/claude-code

# Ensure .claude folder exists
mkdir -p ~/.claude
cat << 'EOF' > ~/.claude/settings.json
{
  "theme": "dark"
}
EOF

# Ensure environment variables load on every new terminal session
cat << 'EOF' >> ~/.bashrc

# Force Node 22 on terminal start
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
nvm use 22 > /dev/null 2>&1

# OpenRouter Configuration
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_MODEL="openrouter/free"
export ANTHROPIC_API_KEY=""

if [ -z "$ANTHROPIC_AUTH_TOKEN" ]; then
    export ANTHROPIC_AUTH_TOKEN="sk-or-v1-DEIN_OPENROUTER_KEY"
fi
EOF

echo "=== Setup Completed ==="
