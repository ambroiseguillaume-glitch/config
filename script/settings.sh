#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# ⚙️ Configuration Interactive VS Code Settings
# ═══════════════════════════════════════════════════════════════

echo "⚙️ Configuration interactive des settings VS Code..."

# Fonctions utilitaires
ask_yes_no() {
    local question=$1
    local default=${2:-"o"}
    
    if [ "$default" = "o" ]; then
        prompt="[O/n]"
    else
        prompt="[o/N]"
    fi
    
    while true; do
        echo -n "$question $prompt: "
        read -r response
        
        if [ -z "$response" ]; then
            response=$default
        fi
        
        case "${response,,}" in
            o|oui|y|yes) return 0 ;;
            n|non|no) return 1 ;;
            *) echo "Répondez par 'o' (oui) ou 'n' (non)" ;;
        esac
    done
}

ask_choice() {
    local question=$1
    shift
    local options=("$@")
    
    echo "$question"
    for i in "${!options[@]}"; do
        echo "  $((i+1)). ${options[i]}"
    done
    
    while true; do
        echo -n "Votre choix [1-${#options[@]}]: "
        read -r choice
        
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "${#options[@]}" ]; then
            return $((choice-1))
        else
            echo "Veuillez choisir un nombre entre 1 et ${#options[@]}"
        fi
    done
}

# ═══════════════════════════════════════════════════════════════
# 🎨 CONFIGURATION THÈME
# ═══════════════════════════════════════════════════════════════

THEME_SETTINGS=""
if [ -n "$THEME_CHOICE" ]; then
    echo "🎨 Installation du thème sélectionné : $THEME_CHOICE"
    
    case "$THEME_CHOICE" in
        "dracula")
            "$CODE_CMD" --install-extension "dracula-theme.theme-dracula" --force > /dev/null 2>&1
            THEME_SETTINGS='
    "workbench.colorTheme": "Dracula",
    "workbench.iconTheme": "material-icon-theme",'
            echo "✅ Thème Dracula installé"
            ;;
        "github")
            "$CODE_CMD" --install-extension "github.github-vscode-theme" --force > /dev/null 2>&1
            THEME_SETTINGS='
    "workbench.colorTheme": "GitHub Dark",
    "workbench.iconTheme": "vscode-icons",'
            echo "✅ Thème GitHub installé"
            ;;
        "one-dark")
            "$CODE_CMD" --install-extension "zhuangtongfa.material-theme" --force > /dev/null 2>&1
            THEME_SETTINGS='
    "workbench.colorTheme": "One Dark Pro",
    "workbench.iconTheme": "material-icon-theme",'
            echo "✅ Thème One Dark Pro installé"
            ;;
        "dark-plus")
            THEME_SETTINGS='
    "workbench.colorTheme": "Dark+",
    "workbench.iconTheme": "vscode-icons",'
            echo "✅ Thème Dark+ (défaut) configuré"
            ;;
    esac
fi

# ═══════════════════════════════════════════════════════════════
# ⚙️ CONFIGURATION INTERACTIVE
# ═══════════════════════════════════════════════════════════════

PYTEST_SETTINGS=""
SIDEBAR_SETTINGS=""
EDITOR_SETTINGS=""

if [ "$INTERACTIVE_CONFIG" = "true" ]; then
    echo ""
    echo "⚙️ Configuration interactive avancée..."
    echo ""
    
    # Configuration Pytest
    if ask_yes_no "🧪 Configurer pytest avec affichage détaillé des prints ?"; then
        PYTEST_SETTINGS='
    "python.testing.pytestEnabled": true,
    "python.testing.unittestEnabled": false,
    "python.testing.pytestArgs": [
        "-v",
        "--tb=short",
        "-s",
        "--no-header"
    ],'
        echo "   ✓ Pytest configuré avec prints détaillés"
    fi
    
    # Configuration Sidebar
    echo ""
    ask_choice "📁 Mode d'organisation de la sidebar :" \
        "Compact (moins d'espace)" \
        "Standard (équilibré)" \
        "Étendu (tous les détails)"
    
    case $? in
        0) # Compact
            SIDEBAR_SETTINGS='
    "workbench.tree.indent": 8,
    "workbench.tree.renderIndentGuides": "none",
    "explorer.compactFolders": true,
    "explorer.decorations.badges": false,'
            echo "   ✓ Sidebar mode compact"
            ;;
        1) # Standard
            SIDEBAR_SETTINGS='
    "workbench.tree.indent": 12,
    "workbench.tree.renderIndentGuides": "onHover",
    "explorer.compactFolders": false,
    "explorer.decorations.badges": true,'
            echo "   ✓ Sidebar mode standard"
            ;;
        2) # Étendu
            SIDEBAR_SETTINGS='
    "workbench.tree.indent": 16,
    "workbench.tree.renderIndentGuides": "always",
    "explorer.compactFolders": false,
    "explorer.decorations.badges": true,
    "explorer.decorations.colors": true,'
            echo "   ✓ Sidebar mode étendu"
            ;;
    esac
    
    # Configuration Editor
    echo ""
    if ask_yes_no "📝 Activer le formatage automatique à la sauvegarde ?"; then
        EDITOR_SETTINGS='
    "editor.formatOnSave": true,
    "editor.formatOnPaste": true,
    "editor.codeActionsOnSave": {
        "source.organizeImports": true,
        "source.fixAll": true
    },'
        echo "   ✓ Formatage automatique activé"
    fi
    
    # File Nesting
    echo ""
    if ask_yes_no "🗂️ Activer le regroupement automatique des fichiers liés ?"; then
        FILE_NESTING='
    "explorer.fileNesting.enabled": true,
    "explorer.fileNesting.expand": false,
    "explorer.fileNesting.patterns": {
        "*.py": "${capture}.ipynb, ${capture}_test.py, ${capture}.pyc",
        "*.ipynb": "${capture}.py, ${capture}.html, ${capture}.pdf",
        "requirements.txt": "requirements-*.txt, pyproject.toml, setup.py, setup.cfg",
        "README.md": "README.*, CHANGELOG.md, LICENSE, .gitignore",
        "package.json": "package-lock.json, yarn.lock, .npmrc"
    },'
        echo "   ✓ Regroupement de fichiers activé"
    else
        FILE_NESTING='
    "explorer.fileNesting.enabled": false,'
    fi
fi

# ═══════════════════════════════════════════════════════════════
# 💾 APPLICATION DES SETTINGS
# ═══════════════════════════════════════════════════════════════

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
        cp "$SETTINGS_PATH" "${SETTINGS_PATH}.backup_interactive_$(date +%Y%m%d_%H%M%S)"
    fi

    # Générer configuration complète
    python3 -c "
import json
import os

settings_file = '$SETTINGS_PATH'

# Configuration de base optimisée Data Science
base_config = {
    # Éditeur
    'editor.fontSize': 14,
    'editor.lineHeight': 1.5,
    'editor.fontFamily': 'Fira Code, Consolas, monospace',
    'editor.fontLigatures': True,
    'editor.minimap.enabled': True,
    'editor.minimap.maxColumn': 80,
    'editor.wordWrap': 'on',
    'editor.rulers': [80, 120],
    'editor.tabSize': 4,
    'editor.insertSpaces': True,
    'editor.detectIndentation': True,
    
    # Terminal
    'terminal.integrated.fontSize': 13,
    'terminal.integrated.fontFamily': 'Fira Code, Consolas, monospace',
    'terminal.integrated.cursorBlinking': True,
    
    # Python spécifique
    'python.defaultInterpreterPath': '/usr/bin/python3',
    'python.linting.enabled': True,
    'python.linting.pylintEnabled': True,
    'python.formatting.provider': 'black',
    'python.formatting.blackArgs': ['--line-length=88'],
    'python.sortImports.args': ['--profile', 'black'],
    
    # Jupyter
    'jupyter.askForKernelRestart': False,
    'jupyter.showCellInputCode': True,
    'jupyter.interactiveWindow.creationMode': 'perFile',
    
    # Files et performance
    'files.autoSave': 'afterDelay',
    'files.autoSaveDelay': 1000,
    'files.trimTrailingWhitespace': True,
    'files.insertFinalNewline': True,
    'files.exclude': {
        '**/__pycache__': True,
        '**/*.pyc': True,
        '**/node_modules': True,
        '**/.git': True,
        '**/.DS_Store': True,
        '**/Thumbs.db': True
    },
    
    # Workspace
    'workbench.startupEditor': 'welcomePage',
    'workbench.enableExperiments': False,
    'workbench.settings.editor': 'json',
    
    # Extensions
    'extensions.autoUpdate': True,
    'extensions.ignoreRecommendations': False,
    
    # Sécurité
    'security.workspace.trust.enabled': True,
    'security.workspace.trust.startupPrompt': 'once',
    
    # Langues
    'locale': 'fr'
}

# Charger settings existants
if os.path.exists(settings_file):
    try:
        with open(settings_file, 'r') as f:
            settings = json.load(f)
    except:
        settings = {}
else:
    settings = {}

# Merger avec config de base
settings.update(base_config)

# Ajouter configurations conditionnelles via template
config_template = '''$THEME_SETTINGS$PYTEST_SETTINGS$SIDEBAR_SETTINGS$EDITOR_SETTINGS$FILE_NESTING'''

# Parser et ajouter les configs supplémentaires
for line in config_template.split('\n'):
    line = line.strip()
    if line and not line.startswith('#') and ':' in line:
        if line.endswith(','):
            line = line[:-1]
        try:
            key, value = line.split(':', 1)
            key = key.strip().strip('\"')
            value = value.strip()
            if value.startswith('\"') and value.endswith('\"'):
                settings[key] = value[1:-1]
            elif value.startswith('{') or value.startswith('['):
                settings[key] = json.loads(value)
            elif value.lower() in ['true', 'false']:
                settings[key] = value.lower() == 'true'
            elif value.isdigit():
                settings[key] = int(value)
            else:
                settings[key] = value
        except:
            pass

# Sauvegarder
with open(settings_file, 'w') as f:
    json.dump(settings, f, indent=4, ensure_ascii=False)

print('✅ Configuration interactive appliquée')
"
    
    echo ""
    echo "✅ Settings configurés dans $SETTINGS_PATH"
else
    echo "⚠️  Impossible de configurer les settings"
fi

echo ""
echo "✅ Configuration interactive terminée !"
echo ""
if [ -n "$THEME_CHOICE" ]; then
    echo "🎨 Thème: $THEME_CHOICE activé"
fi
if [ "$INTERACTIVE_CONFIG" = "true" ]; then
    echo "⚙️ Configurations personnalisées appliquées"
fi
echo ""