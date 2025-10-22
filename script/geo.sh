#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 🗺️ Extensions Géospatiales - Focus données géographiques
# ═══════════════════════════════════════════════════════════════

echo "🗺️ Installation extensions géospatiales..."

# Fonction d'installation
install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "🗺️  $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 🗺️ GÉOSPATIAL CORE
# ═══════════════════════════════════════════════════════════════
echo "━━━ Géospatial Core ━━━"
install_extension "RandomFractalsInc.geo-data-viewer" "Geo Data Viewer"
install_extension "RandomFractalsInc.vscode-data-preview" "Data Preview"
install_extension "RandomFractalsInc.vscode-data-table" "Data Table"
install_extension "mechatroner.rainbow-csv" "Rainbow CSV"
install_extension "dvirtz.parquet-viewer" "Parquet Viewer"
echo ""

# ═══════════════════════════════════════════════════════════════
# 📊 FORMATS DE DONNÉES GÉOGRAPHIQUES
# ═══════════════════════════════════════════════════════════════
echo "━━━ Formats de données géographiques ━━━"
install_extension "ZainChen.json" "JSON Tools"
install_extension "redhat.vscode-yaml" "YAML"
install_extension "ms-vscode.hexeditor" "Hex Editor"
install_extension "GrapeCity.gc-excelviewer" "Excel Viewer"
install_extension "janisdd.vscode-edit-csv" "Edit CSV"
echo ""

# ═══════════════════════════════════════════════════════════════
# 🌐 WEB MAPPING & APIs GÉOSPATIALES
# ═══════════════════════════════════════════════════════════════
echo "━━━ Web Mapping & APIs ━━━"
install_extension "humao.rest-client" "REST Client"
echo ""

# ═══════════════════════════════════════════════════════════════
# 🗑️ NETTOYAGE EXTENSIONS INDÉSIRABLES
# ═══════════════════════════════════════════════════════════════
echo "━━━ Nettoyage extensions indésirables ━━━"

# Liste des extensions à supprimer
UNWANTED_EXTENSIONS=(
    "streetsidesoftware.code-spell-checker"
    "streetsidesoftware.code-spell-checker-french"
    "rangav.vscode-thunder-client"
    "42Crunch.vscode-openapi"
    "tomasvergara.vscode-fontawesome-gallery"
)

for ext in "${UNWANTED_EXTENSIONS[@]}"; do
    ext_name=$(echo "$ext" | cut -d'.' -f2)
    echo -n "🗑️  Suppression $ext_name... "
    if "$CODE_CMD" --list-extensions | grep -q "$ext"; then
        "$CODE_CMD" --uninstall-extension "$ext" > /dev/null 2>&1
        echo "🗑️"
    else
        echo "✓"
    fi
done

# Vérification et suppression automatique d'extensions non désirées
echo -n "🔍 Détection extensions non listées... "
INSTALLED_EXTENSIONS=$("$CODE_CMD" --list-extensions)

# Liste des extensions autorisées (whitelist)
ALLOWED_EXTENSIONS=(
    # Core Python
    "ms-python.python"
    "ms-python.vscode-pylance"
    "ms-python.black-formatter"
    "ms-python.isort"
    "ms-python.flake8"
    "ms-python.vscode-python-envs"
    "ms-python.debugpy"
    "ms-python.pytest"

    # Jupyter
    "ms-toolsai.jupyter"
    "ms-toolsai.jupyter-keymap"
    "ms-toolsai.jupyter-renderers"
    "ms-toolsai.datawrangler"
    "ms-toolsai.vscode-jupyter-cell-tags"
    "ms-toolsai.vscode-jupyter-slideshow"

    # Géospatial
    "RandomFractalsInc.geo-data-viewer"
    "RandomFractalsInc.vscode-data-preview"
    "RandomFractalsInc.vscode-data-table"
    "mechatroner.rainbow-csv"
    "dvirtz.parquet-viewer"

    # Database
    "cweijan.vscode-database-client2"
    "ms-ossdata.vscode-postgresql"
    "ms-mssql.sql-database-projects"

    # Git & Productivité
    "eamodio.gitlens"
    "mhutchie.git-graph"
    "usernamehw.errorlens"
    "Gruntfuggly.todo-tree"
    "aaron-bond.better-comments"

    # Documentation
    "hediet.vscode-drawio"
    "yzhang.markdown-all-in-one"
    "shd101wyy.markdown-preview-enhanced"
    "bierner.markdown-mermaid"

    # Docker
    "ms-azuretools.vscode-docker"
    "ms-vscode-remote.remote-containers"

    # Formats
    "ZainChen.json"
    "redhat.vscode-yaml"
    "ms-vscode.hexeditor"
    "GrapeCity.gc-excelviewer"
    "janisdd.vscode-edit-csv"

    # Web
    "humao.rest-client"

    # Thème
    "dracula-theme.theme-dracula"
    "PKief.material-icon-theme"

    # Français
    "ms-ceintl.vscode-language-pack-fr"

    # Copilot
    "GitHub.copilot"
    "GitHub.copilot-chat"
    "ms-vscode.copilot-mermaid-diagram"
    "ms-vscode.vscode-copilot-data-analysis"

    # Testing
    "littlefoxteam.vscode-python-test-adapter"

    # Tools
    "njpwerner.autodocstring"
)

# Convertir en pattern grep
ALLOWED_PATTERN=$(IFS='|'; echo "${ALLOWED_EXTENSIONS[*]}")

# Trouver extensions non autorisées
SUSPICIOUS_EXTENSIONS=$(echo "$INSTALLED_EXTENSIONS" | grep -v -E "^($ALLOWED_PATTERN)$" || true)

if [ -n "$SUSPICIOUS_EXTENSIONS" ]; then
    echo "⚠️"
    echo ""
    echo "🚨 Extensions non listées détectées :"
    echo "$SUSPICIOUS_EXTENSIONS" | sed 's/^/   • /'
    echo ""
    read -p "🗑️  Veux-tu les supprimer automatiquement ? (o/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[OoYy]$ ]]; then
        echo "$SUSPICIOUS_EXTENSIONS" | while read -r ext; do
            if [ -n "$ext" ]; then
                echo -n "🗑️  Suppression $ext... "
                "$CODE_CMD" --uninstall-extension "$ext" > /dev/null 2>&1
                echo "🗑️"
            fi
        done
        echo "✅ Nettoyage terminé"
    else
        echo "⏭️  Extensions conservées"
    fi
else
    echo "✅"
fi
echo ""

echo "✅ Extensions géospatiales installées !"
echo "🗑️  Extensions indésirables supprimées"
echo "🔍 Vérification whitelist effectuée"
