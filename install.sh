#!/bin/bash

echo "=== Starte Codespace Setup für Claude Code & OpenRouter ==="

# 1. NVM laden & Node.js auf v22 aktualisieren (Claude Code benötigt Node >= 22)
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    . "$NVM_DIR/nvm.sh"
    echo "Installiere und aktiviere Node.js v22..."
    nvm install 22
    nvm use 22
    nvm alias default 22
fi

# 2. Claude Code global installieren
echo "Installiere Claude Code..."
npm install -g @anthropic-ai/claude-code

# 3. .claude Ordner & Basiskonfiguration erstellen
mkdir -p ~/.claude
cat << 'EOF' > ~/.claude/settings.json
{
  "theme": "dark"
}
EOF

# 4. Umgebungsvariablen dauerhaft in .bashrc hinterlegen
cat << 'EOF' >> ~/.bashrc

# --- Claude Code & OpenRouter Configuration ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_MODEL="openrouter/free"
export ANTHROPIC_API_KEY=""

# Falls ANTHROPIC_AUTH_TOKEN nicht als Secret gesetzt ist, wird ein Standardwert genutzt:
if [ -z "$ANTHROPIC_AUTH_TOKEN" ]; then
    export ANTHROPIC_AUTH_TOKEN="sk-or-v1-DEIN_OPENROUTER_KEY"
fi
EOF

echo "=== Setup abgeschlossen! Node 22 & Claude Code sind startklar. ==="
