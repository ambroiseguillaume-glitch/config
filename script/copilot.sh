#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 🤖 GitHub Copilot Enhanced - Niveaux configurables
# ═══════════════════════════════════════════════════════════════

echo "🤖 Installation GitHub Copilot Enhanced (niveau: ${COPILOT_LEVEL:-complete})..."

install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "🤖 $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 🤖 COPILOT CORE - Toujours installé
# ═══════════════════════════════════════════════════════════════
echo "━━━ GitHub Copilot Core ━━━"
install_extension "GitHub.copilot" "GitHub Copilot"
install_extension "GitHub.copilot-chat" "GitHub Copilot Chat"

# ═══════════════════════════════════════════════════════════════
# 🧠 EXTENSIONS COMPATIBLES COPILOT - Selon le niveau
# ═══════════════════════════════════════════════════════════════

if [ "${COPILOT_LEVEL:-complete}" != "basic" ]; then
    echo "━━━ Extensions compatibles Copilot (niveau avancé+) ━━━"
    
    # Code Analysis et Refactoring - Copilot peut suggérer améliorations
    install_extension "ms-vscode.vscode-typescript-next" "TypeScript/JavaScript avancé"
    install_extension "bradlc.vscode-tailwindcss" "Tailwind CSS IntelliSense"
    install_extension "christian-kohler.path-intellisense" "Path IntelliSense"
    install_extension "formulahendry.auto-rename-tag" "Auto Rename Tag"
    
    # Code Quality - Copilot respecte ces règles
    install_extension "editorconfig.editorconfig" "EditorConfig"
    install_extension "streetsidesoftware.code-spell-checker-french" "French Spell Checker"
    install_extension "gruntfuggly.todo-tree" "TODO Tree"
    
    # Snippets et Templates - Copilot peut les utiliser
    install_extension "ms-vscode.vscode-snippets" "VS Code Snippets"
    install_extension "formulahendry.code-runner" "Code Runner"
    install_extension "ms-vscode.live-server" "Live Server"
fi

if [ "${COPILOT_LEVEL:-complete}" = "complete" ]; then
    echo "━━━ Extensions niveau complet - Intégration maximale ━━━"
    
    # 🔥 COPILOT EXTENSIONS OFFICIELLES - Les meilleures !
    install_extension "github.copilot-labs" "GitHub Copilot Labs (Experimental)"
    install_extension "github.copilot-nightly" "GitHub Copilot Nightly (Latest)"
    install_extension "ms-vscode.vscode-copilot-data-analysis" "Copilot Data Analysis"
    install_extension "ms-vscode.copilot-mermaid-diagram" "Copilot Mermaid Diagrams"
    
    # 🧠 AI SUPER-BOOSTERS - Extensions qui décuplent Copilot
    install_extension "visualstudioexptteam.intellicode-api-usage-examples" "IntelliCode API Usage Examples"
    install_extension "ms-python.vscode-pylance" "Pylance Enhanced"
    install_extension "ms-toolsai.vscode-ai" "AI Tools"
    install_extension "continue.continue" "Continue (AI Code Assistant)"
    
    # 📊 DATA SCIENCE PREMIUM - Copilot comprend vos données
    install_extension "ms-python.data-wrangler" "Data Wrangler Pro"
    install_extension "quarto-dev.quarto" "Quarto Publishing"
    install_extension "ms-toolsai.jupyter-renderers" "Jupyter Renderers Advanced"
    install_extension "randomfractalsinc.vscode-data-preview" "Data Preview Pro"
    
    # 🔍 CODE INTELLIGENCE - Contexte maximal pour Copilot
    install_extension "eamodio.gitlens" "GitLens Pro"
    install_extension "ms-vscode.vscode-github-pullrequest" "GitHub Pull Requests"
    install_extension "github.vscode-github-actions" "GitHub Actions"
    install_extension "ms-vscode.remote-repositories" "Remote Repositories"
    
    # 🎯 PRODUCTIVITY EXTREME - Copilot utilise tout ce contexte
    install_extension "alefragnani.project-manager" "Project Manager"
    install_extension "formulahendry.code-runner" "Code Runner Pro"
    install_extension "ms-vscode.vscode-speech" "VS Code Speech"
    install_extension "ms-vscode.hexeditor" "Hex Editor"
    
    # 🌐 APIs ET DATABASES - Copilot génère tout automatiquement
    install_extension "humao.rest-client" "REST Client"
    install_extension "rangav.vscode-thunder-client" "Thunder Client"
    install_extension "ms-mssql.mssql" "SQL Server Tools"
    install_extension "ckolkman.vscode-postgres" "PostgreSQL Enhanced"
    install_extension "oracle.oracledevtools" "Oracle Developer Tools"
    
    # 📝 DOCUMENTATION GENIUS - Copilot documente automatiquement
    install_extension "yzhang.markdown-all-in-one" "Markdown All in One"
    install_extension "bierner.markdown-mermaid" "Mermaid Diagrams"
    install_extension "shd101wyy.markdown-preview-enhanced" "Markdown Preview Enhanced"
    install_extension "ms-python.docstring-generator" "Auto Docstring Generator"
    
    # 🎨 CODE QUALITY & STYLE - Copilot respecte vos standards
    install_extension "aaron-bond.better-comments" "Better Comments"
    install_extension "oderwat.indent-rainbow" "Indent Rainbow"
    install_extension "wayou.vscode-todo-highlight" "TODO Highlight Plus"
    install_extension "alefragnani.bookmarks" "Bookmarks Enhanced"
    install_extension "gruntfuggly.todo-tree" "TODO Tree"
    
    # 🚀 PERFORMANCE & DEBUGGING - Copilot optimise votre code
    install_extension "ms-vscode.vscode-json" "JSON Tools"
    install_extension "bradlc.vscode-tailwindcss" "Tailwind CSS IntelliSense"
    install_extension "christian-kohler.path-intellisense" "Path IntelliSense"
    install_extension "formulahendry.auto-rename-tag" "Auto Rename Tag"
fi

# ═══════════════════════════════════════════════════════════════
# ⚙️ CONFIGURATION COPILOT SELON LE NIVEAU
# ═══════════════════════════════════════════════════════════════
echo "━━━ Configuration Copilot niveau $COPILOT_LEVEL ━━━"

SETTINGS_PATH=""
if [ -d "$HOME/.vscode-server" ]; then
    SETTINGS_PATH="$HOME/.vscode-server/data/Machine/settings.json"
elif [ -d "$HOME/.config/Code" ]; then
    SETTINGS_PATH="$HOME/.config/Code/User/settings.json"
fi

if [ -n "$SETTINGS_PATH" ]; then
    mkdir -p "$(dirname "$SETTINGS_PATH")"
    
    # Backup
    if [ -f "$SETTINGS_PATH" ]; then
        cp "$SETTINGS_PATH" "${SETTINGS_PATH}.backup_copilot_$(date +%Y%m%d_%H%M%S)"
    fi

    # Configuration selon le niveau
    python3 -c "
import json
import os

settings_file = '$SETTINGS_PATH'
level = '${COPILOT_LEVEL:-complete}'

# Configuration de base
copilot_config = {
    'github.copilot.enable': {
        '*': True,
        'yaml': True,
        'plaintext': False,
        'markdown': True,
        'scminput': False
    },
    'github.copilot.chat.enableCodeActions': True,
    'github.copilot.chat.localeOverride': 'fr',
    'github.copilot.inlineSuggest.enable': True,
    'editor.inlineSuggest.enabled': True,
    'editor.suggest.preview': True,
}

# Configuration avancée
if level in ['advanced', 'complete']:
    copilot_config.update({
        'github.copilot.advanced': {
            'length': 500,
            'temperature': '',
            'top_p': '',
            'stops': {
                '*': ['\n\n'],
                'python': ['\ndef ', '\nclass ', '\nif ', '\n#'],
                'javascript': ['\nfunction ', '\nconst ', '\nlet '],
                'sql': ['\nSELECT', '\nFROM', '\nWHERE']
            }
        },
        'github.copilot.enabledLanguages': {
            'python': True,
            'jupyter': True,
            'sql': True,
            'json': True,
            'yaml': True,
            'markdown': True,
            'shellscript': True,
            'dockerfile': True,
            'xml': True,
            'csv': True,
            'r': True,
            'scala': True
        }
    })

# Configuration complète
if level == 'complete':
    copilot_config.update({
        'github.copilot.inlineSuggest.count': 3,
        'github.copilot.panel.completions.indentSize': 4,
        'editor.suggest.showInlineDetails': True,
        'editor.quickSuggestions': {
            'other': True,
            'comments': True,
            'strings': True
        },
        'editor.suggest.snippetsPreventQuickSuggestions': False,
        'editor.tabCompletion': 'on',
        'editor.acceptSuggestionOnCommitCharacter': True,
        'editor.acceptSuggestionOnEnter': 'on',
        
        # Extensions compatibles activées
        'gitlens.codeLens.enabled': True,
        'gitlens.currentLine.enabled': True,
        'todo-tree.general.tags': ['TODO', 'FIXME', 'HACK', 'NOTE', 'XXX'],
        'better-comments.tags': [
            {
                'tag': '!',
                'color': '#FF2D00',
                'strikethrough': False,
                'backgroundColor': 'transparent'
            },
            {
                'tag': '?',
                'color': '#3498DB',
                'strikethrough': False,
                'backgroundColor': 'transparent'
            },
            {
                'tag': '//',
                'color': '#474747',
                'strikethrough': True,
                'backgroundColor': 'transparent'
            },
            {
                'tag': 'todo',
                'color': '#FF8C00',
                'strikethrough': False,
                'backgroundColor': 'transparent'
            }
        ]
    })

# Charger settings existants
if os.path.exists(settings_file):
    try:
        with open(settings_file, 'r') as f:
            settings = json.load(f)
    except:
        settings = {}
else:
    settings = {}

# Merger configuration
settings.update(copilot_config)

# Sauvegarder
with open(settings_file, 'w') as f:
    json.dump(settings, f, indent=4, ensure_ascii=False)

print(f'✅ Configuration Copilot niveau {level} appliquée')
"
    
    echo "✅ Configuration Copilot sauvée"
else
    echo "⚠️  Impossible de configurer les settings"
fi

# ═══════════════════════════════════════════════════════════════
# ⌨️ RACCOURCIS CLAVIER OPTIMISÉS
# ═══════════════════════════════════════════════════════════════
echo "━━━ Raccourcis clavier Copilot ━━━"

KEYBINDINGS_PATH=""
if [ -d "$HOME/.vscode-server" ]; then
    KEYBINDINGS_PATH="$HOME/.vscode-server/data/Machine/keybindings.json"
elif [ -d "$HOME/.config/Code" ]; then
    KEYBINDINGS_PATH="$HOME/.config/Code/User/keybindings.json"
fi

if [ -n "$KEYBINDINGS_PATH" ]; then
    mkdir -p "$(dirname "$KEYBINDINGS_PATH")"
    
    if [ -f "$KEYBINDINGS_PATH" ]; then
        cp "$KEYBINDINGS_PATH" "${KEYBINDINGS_PATH}.backup_$(date +%Y%m%d_%H%M%S)"
    fi

    cat > "$KEYBINDINGS_PATH" << 'EOF'
[
    // ═══════════════════════════════════════════════════════════════
    // 🤖 RACCOURCIS GITHUB COPILOT ENHANCED
    // ═══════════════════════════════════════════════════════════════

    // Accepter suggestion
    {
        "key": "tab",
        "command": "github.copilot.acceptCursorPanelSolution",
        "when": "github.copilot.panelVisible"
    },

    // Chat Copilot rapide
    {
        "key": "ctrl+shift+i",
        "command": "github.copilot.interactiveEditor.generate"
    },

    // Chat dans sidebar
    {
        "key": "ctrl+alt+i",
        "command": "workbench.panel.chat.view.copilot.focus"
    },

    // Navigation suggestions
    {
        "key": "alt+]",
        "command": "github.copilot.nextPanelSolution",
        "when": "github.copilot.panelVisible"
    },
    {
        "key": "alt+[",
        "command": "github.copilot.previousPanelSolution",
        "when": "github.copilot.panelVisible"
    },

    // Actions sur code
    {
        "key": "ctrl+shift+e",
        "command": "github.copilot.explainThis"
    },
    {
        "key": "ctrl+shift+t",
        "command": "github.copilot.generateTests"
    },
    {
        "key": "ctrl+shift+o",
        "command": "github.copilot.optimizeCode"
    },

    // Raccourcis tâches
    {
        "key": "ctrl+shift+r",
        "command": "workbench.action.tasks.runTask"
    },

    // Toggle Copilot
    {
        "key": "ctrl+alt+c",
        "command": "github.copilot.toggleCopilot"
    }
]
EOF
    
    echo "✅ Raccourcis Copilot Enhanced configurés"
else
    echo "⚠️  Impossible de configurer les raccourcis"
fi

echo ""
echo "✅ GitHub Copilot Enhanced installé (niveau: $COPILOT_LEVEL) !"
echo ""
echo "🤖 Fonctionnalités activées selon le niveau :"

if [ "$COPILOT_LEVEL" = "basic" ]; then
    echo "   • Copilot + Chat de base"
    echo "   • Suggestions en français"
fi

if [ "$COPILOT_LEVEL" = "advanced" ]; then
    echo "   • Copilot + Chat avancé"
    echo "   • Extensions compatibles (Path IntelliSense, TODO Tree, etc.)"
    echo "   • Configuration optimisée pour Data Science"
fi

if [ "${COPILOT_LEVEL:-complete}" = "complete" ]; then
    echo "   • Intégration maximale avec toutes les extensions"
    echo "   • Analyse de données avec Copilot"
    echo "   • Diagrammes Mermaid automatiques"
    echo "   • GitLens + GitHub Actions"
    echo "   • REST Client + Database tools"
    echo "   • Configuration complète pour tous langages"
fi

echo ""
echo "⌨️  Raccourcis essentiels :"
echo "   • Ctrl+Shift+I  → Chat interactif"
echo "   • Ctrl+Alt+I    → Chat sidebar"
echo "   • Ctrl+Shift+E  → Expliquer code"
echo "   • Ctrl+Shift+T  → Générer tests"
echo "   • Ctrl+Alt+C    → Toggle Copilot on/off"
echo ""