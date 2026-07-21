#!/bin/bash

echo "=== Starte Installation von Claude Code & Node 22 ==="

# 1. NVM laden
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# 2. Node.js auf Version 22 aktualisieren (Pflicht für Claude Code)
echo "Installiere Node.js 22..."
nvm install 22
nvm use 22
nvm alias default 22

# 3. Claude Code global installieren
echo "Installiere Claude Code..."
npm install -g @anthropic-ai/claude-code

# 4. .claude-Ordner & Einstellungen anlegen
mkdir -p ~/.claude
cat << 'EOF' > ~/.claude/settings.json
{
  "theme": "dark"
}
EOF

# 5. Konfiguration dauerhaft in der .bashrc verankern
cat << 'EOF' >> ~/.bashrc

# --- Node 22 & Claude Code Setup ---
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# OpenRouter Konfiguration
export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_MODEL="openrouter/free"
export ANTHROPIC_API_KEY=""

# Falls kein Key in den Codespace Secrets liegt, Fallback nutzen:
if [ -z "$ANTHROPIC_AUTH_TOKEN" ]; then
    export ANTHROPIC_AUTH_TOKEN="sk-or-v1-DEIN_OPENROUTER_KEY"
fi
EOF

echo "=== Setup erfolgreich abgeschlossen! ==="
