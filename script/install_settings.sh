#!/bin/bash
# Utilitaire pour installer la config VS Code utilisateur

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$PROJECT_DIR/settings_cleaned.json"

if [ -d "$HOME/.vscode-server" ]; then
    DEST="$HOME/.vscode-server/data/Machine/settings.json"
else
    DEST="$HOME/.config/Code/User/settings.json"
fi

if [ -f "$SRC" ]; then
    cp "$SRC" "$DEST"
    echo "✅ settings.json installé dans $DEST"
else
    echo "❌ settings_cleaned.json introuvable ($SRC)"
    exit 1
fi
