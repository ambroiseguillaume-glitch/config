#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 🎯 INSTALLATION INTERACTIVE VS CODE - Data Science + Géospatial
# ═══════════════════════════════════════════════════════════════

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎯 INSTALLATION INTERACTIVE VS CODE"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "👋 Bonjour ! Configurons VS Code selon vos besoins spécifiques."
echo ""

# Variables globales
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$SCRIPT_DIR/script"
LOG_FILE="$HOME/vscode_interactive_$(date +%Y%m%d_%H%M%S).log"

# Vérification VS Code
CODE_CMD=""
if command -v code &> /dev/null; then
    CODE_CMD="code"
elif [ -n "$VSCODE_IPC_HOOK_CLI" ]; then
    CODE_CMD=$(find ~/.vscode-server -name "code" -type f -executable 2>/dev/null | head -1)
fi

if [ -z "$CODE_CMD" ]; then
    echo "❌ VS Code non accessible. Assure-toi d'être connecté via VS Code Remote."
    exit 1
fi

export CODE_CMD

# ═══════════════════════════════════════════════════════════════
# 🎨 FONCTIONS UTILITAIRES
# ═══════════════════════════════════════════════════════════════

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

        # Si vide, utiliser la valeur par défaut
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

log_step() {
    local step=$1
    local message=$2
    echo "[$step] $message" | tee -a "$LOG_FILE"
}

# ═══════════════════════════════════════════════════════════════
# 📊 SÉLECTION INTERACTIVE DES COMPOSANTS
# ═══════════════════════════════════════════════════════════════

echo "🔧 Sélectionnez les composants à installer :"
echo ""

# Python Core
INSTALL_PYTHON_CORE=false
if ask_yes_no "📦 Installer Python Core (Pylance, Python, IntelliCode) ?"; then
    INSTALL_PYTHON_CORE=true
    echo "   ✓ Python Core sélectionné"
fi

# Jupyter
INSTALL_JUPYTER=false
if ask_yes_no "📓 Installer support Jupyter (Notebooks, Kernel, Variables) ?"; then
    INSTALL_JUPYTER=true
    echo "   ✓ Jupyter sélectionné"
fi

# Data Science
INSTALL_DATA_SCIENCE=false
if ask_yes_no "📊 Installer Data Science (Pandas, CSV Viewer, Excel, Data Wrangler) ?"; then
    INSTALL_DATA_SCIENCE=true
    echo "   ✓ Data Science sélectionné"
fi

# Géospatial
INSTALL_GEOSPATIAL=false
if ask_yes_no "🗺️  Installer Géospatial (Geo Data Viewer, Data Preview, Map tools) ?"; then
    INSTALL_GEOSPATIAL=true
    echo "   ✓ Géospatial sélectionné"
fi

# Base de données
INSTALL_DATABASE=false
if ask_yes_no "🛢️  Installer support Base de données (PostgreSQL, SQL tools) ?"; then
    INSTALL_DATABASE=true
    echo "   ✓ Base de données sélectionné"
fi

# GitHub Copilot
INSTALL_COPILOT=false
COPILOT_LEVEL=""
if ask_yes_no "🤖 Installer GitHub Copilot ?"; then
    INSTALL_COPILOT=true
    echo ""
    ask_choice "🎯 Niveau d'intégration Copilot :" \
        "Basique (Copilot + Chat)" \
        "Avancé (+ Extensions compatibles)" \
        "Complet (+ Analyse données + Diagrammes)"

    case $? in
        0) COPILOT_LEVEL="basic" ;;
        1) COPILOT_LEVEL="advanced" ;;
        2) COPILOT_LEVEL="complete" ;;
    esac
    echo "   ✓ Copilot niveau $COPILOT_LEVEL sélectionné"
fi

# Git et productivité
INSTALL_GIT_PRODUCTIVITY=false
if ask_yes_no "🔧 Installer outils Git et Productivité (GitLens, TODO Highlight, etc.) ?"; then
    INSTALL_GIT_PRODUCTIVITY=true
    echo "   ✓ Git et Productivité sélectionné"
fi

# Thème et apparence
INSTALL_THEME=false
THEME_CHOICE=""
if ask_yes_no "🎨 Configurer thème et apparence ?"; then
    INSTALL_THEME=true
    echo ""
    ask_choice "🎨 Choix du thème :" \
        "Dracula (recommandé pour Data Science)" \
        "Dark+ (défaut VS Code)" \
        "GitHub Theme" \
        "One Dark Pro"

    case $? in
        0) THEME_CHOICE="dracula" ;;
        1) THEME_CHOICE="dark-plus" ;;
        2) THEME_CHOICE="github" ;;
        3) THEME_CHOICE="one-dark" ;;
    esac
    echo "   ✓ Thème $THEME_CHOICE sélectionné"
fi

# Tâches VS Code
INSTALL_TASKS=false
if ask_yes_no "🎯 Installer tâches VS Code pour Data Science ?"; then
    INSTALL_TASKS=true
    echo "   ✓ Tâches VS Code sélectionnées"
fi

# Configuration interactive avancée
INTERACTIVE_CONFIG=false
if ask_yes_no "⚙️  Configuration interactive avancée (pytest, sidebar, etc.) ?"; then
    INTERACTIVE_CONFIG=true
    echo "   ✓ Configuration interactive sélectionnée"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📋 RÉSUMÉ DE L'INSTALLATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Afficher résumé
[ "$INSTALL_PYTHON_CORE" = true ] && echo "✓ Python Core"
[ "$INSTALL_JUPYTER" = true ] && echo "✓ Jupyter"
[ "$INSTALL_DATA_SCIENCE" = true ] && echo "✓ Data Science"
[ "$INSTALL_GEOSPATIAL" = true ] && echo "✓ Géospatial"
[ "$INSTALL_DATABASE" = true ] && echo "✓ Base de données"
[ "$INSTALL_COPILOT" = true ] && echo "✓ GitHub Copilot ($COPILOT_LEVEL)"
[ "$INSTALL_GIT_PRODUCTIVITY" = true ] && echo "✓ Git et Productivité"
[ "$INSTALL_THEME" = true ] && echo "✓ Thème ($THEME_CHOICE)"
[ "$INSTALL_TASKS" = true ] && echo "✓ Tâches VS Code"
[ "$INTERACTIVE_CONFIG" = true ] && echo "✓ Configuration interactive"

echo ""
if ! ask_yes_no "🚀 Continuer avec cette configuration ?"; then
    echo "❌ Installation annulée."
    exit 0
fi

# ═══════════════════════════════════════════════════════════════
# 🚀 EXÉCUTION DE L'INSTALLATION
# ═══════════════════════════════════════════════════════════════

START_TIME=$(date +%s)
echo ""
echo "🚀 Début de l'installation..."
echo ""

# Python Core
if [ "$INSTALL_PYTHON_CORE" = true ]; then
    log_step "PYTHON" "🐍 Installation Python Core..."
    if [ -f "$SCRIPTS_DIR/python.sh" ]; then
        bash "$SCRIPTS_DIR/python.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Python Core manquant"
    fi
fi

if [ "$INSTALL_JUPYTER" = true ]; then
    log_step "JUPYTER" "📓 Installation Jupyter..."
    if [ -f "$SCRIPTS_DIR/jupyter.sh" ]; then
        bash "$SCRIPTS_DIR/jupyter.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Jupyter manquant"
    fi
fi

if [ "$INSTALL_DATA_SCIENCE" = true ]; then
    log_step "DATASCIENCE" "📊 Installation Data Science..."
    if [ -f "$SCRIPTS_DIR/datascience.sh" ]; then
        bash "$SCRIPTS_DIR/datascience.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Data Science manquant"
    fi
fi

if [ "$INSTALL_GEOSPATIAL" = true ]; then
    log_step "GEOSPATIAL" "🗺️  Installation Géospatial..."
    if [ -f "$SCRIPTS_DIR/geo.sh" ]; then
        bash "$SCRIPTS_DIR/geo.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Géospatial manquant"
    fi
fi

if [ "$INSTALL_COPILOT" = true ]; then
    log_step "COPILOT" "🤖 Installation GitHub Copilot ($COPILOT_LEVEL)..."
    export COPILOT_LEVEL
    if [ -f "$SCRIPTS_DIR/copilot.sh" ]; then
        bash "$SCRIPTS_DIR/copilot.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Copilot Enhanced manquant"
    fi
fi

if [ "$INSTALL_THEME" = true ] || [ "$INTERACTIVE_CONFIG" = true ]; then
    log_step "SETTINGS" "⚙️  Configuration settings..."
    export THEME_CHOICE
    export INTERACTIVE_CONFIG
    if [ -f "$SCRIPTS_DIR/settings.sh" ]; then
        bash "$SCRIPTS_DIR/settings.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Settings interactif manquant"
    fi
fi

if [ "$INSTALL_DATABASE" = true ]; then
    log_step "DATABASE" "🛢️  Configuration base de données..."
    if [ -f "$SCRIPTS_DIR/database.sh" ]; then
        bash "$SCRIPTS_DIR/database.sh" 2>&1 | tee -a "$LOG_FILE"
    else
        log_step "ERROR" "❌ Script Database manquant"
    fi
fi

# Tâches VS Code
if [ "$INSTALL_TASKS" = true ]; then
    log_step "TASKS" "🎯 Installation tâches VS Code..."
    WORKSPACE_VSCODE_DIR="$SCRIPT_DIR/.vscode"
    mkdir -p "$WORKSPACE_VSCODE_DIR"
    if [ -f "$SCRIPT_DIR/.vscode/tasks.json" ]; then
        log_step "TASKS" "✅ Tâches VS Code installées"
    else
        log_step "ERROR" "❌ Fichier tasks.json manquant"
    fi
fi

# ═══════════════════════════════════════════════════════════════
# 🎉 FINALISATION
# ═══════════════════════════════════════════════════════════════

END_TIME=$(date +%s)
DURATION=$((END_TIME - START_TIME))
MINUTES=$((DURATION / 60))
SECONDS=$((DURATION % 60))

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎉 INSTALLATION INTERACTIVE TERMINÉE !"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "⏱️  Durée: ${MINUTES}m ${SECONDS}s"
echo "📝 Log: $LOG_FILE"
echo ""
echo "🚀 Prochaines étapes :"
echo "   1. Redémarrer VS Code pour voir tous les changements"
if [ "$INSTALL_COPILOT" = true ]; then
    echo "   2. Se connecter à GitHub Copilot si nécessaire"
fi
if [ "$INSTALL_TASKS" = true ]; then
    echo "   3. Tester les tâches : Ctrl+Shift+P → 'Tasks: Run Task'"
fi
if [ "$INSTALL_DATABASE" = true ]; then
    echo "   4. Configurer la connexion à votre base de données"
fi
echo ""
echo "🌟 VS Code est maintenant configuré selon vos préférences !"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Proposer d'installer le settings VS Code
if ask_yes_no "Installer la configuration utilisateur VS Code (settings_cleaned.json) ?"; then
    bash "$SCRIPT_DIR/script/install_settings.sh"
fi
