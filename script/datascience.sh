#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 📊 Extensions Data Science - Optimisées pour Copilot
# ═══════════════════════════════════════════════════════════════

echo "📊 Installation Data Science + Extensions Copilot-compatibles..."

install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "📊 $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 📊 DONNÉES ET VISUALISATION
# ═══════════════════════════════════════════════════════════════
echo "━━━ Données et Visualisation ━━━"
install_extension "ms-python.data-wrangler" "Data Wrangler (manipulation données)"
install_extension "janisdd.vscode-edit-csv" "Edit CSV"
install_extension "mechatroner.rainbow-csv" "Rainbow CSV"
install_extension "grapecity.gc-excelviewer" "Excel Viewer"
install_extension "randomfractalsinc.vscode-data-preview" "Data Preview"

# ═══════════════════════════════════════════════════════════════
# 📈 ANALYSE ET STATISTIQUES - Copilot peut suggérer analyses
# ═══════════════════════════════════════════════════════════════
echo "━━━ Analyse et Statistiques ━━━"
install_extension "ms-python.gather" "Jupyter Gather"
install_extension "ms-vscode.vscode-json" "JSON Tools"
install_extension "tamasfe.even-better-toml" "TOML Support"
install_extension "redhat.vscode-yaml" "YAML Support"

# ═══════════════════════════════════════════════════════════════
# 🔧 OUTILS DE DÉVELOPPEMENT DATA - Compatible Copilot
# ═══════════════════════════════════════════════════════════════
echo "━━━ Outils développement Data ━━━"
install_extension "ms-python.python-env-manager" "Python Environment Manager"
install_extension "ms-vscode.hexeditor" "Hex Editor (fichiers binaires)"
install_extension "ms-vscode.remote-explorer" "Remote Explorer"

# ═══════════════════════════════════════════════════════════════
# 📋 DOCUMENTATION ET EXPORT - Copilot peut aider à documenter
# ═══════════════════════════════════════════════════════════════
echo "━━━ Documentation et Export ━━━"
install_extension "yzhang.markdown-all-in-one" "Markdown All in One"
install_extension "davidanson.vscode-markdownlint" "Markdown Linting"
install_extension "bierner.markdown-mermaid" "Mermaid Diagrams"
install_extension "james-yu.latex-workshop" "LaTeX Workshop"

# ═══════════════════════════════════════════════════════════════
# 🎨 THÈMES ET ICONS - Meilleure visibilité data
# ═══════════════════════════════════════════════════════════════
echo "━━━ Thèmes et Icons ━━━"
install_extension "vscode-icons-team.vscode-icons" "VSCode Icons"
install_extension "pkief.material-icon-theme" "Material Icon Theme"

echo ""
echo "✅ Data Science installé avec extensions Copilot-compatibles !"
echo ""
echo "🚀 Fonctionnalités activées :"
echo "   • Manipulation données visuelles (Data Wrangler)"
echo "   • Éditeurs CSV/Excel avancés"
echo "   • Visualisation données en direct"
echo "   • Support formats : JSON, YAML, TOML"
echo "   • Documentation Markdown + LaTeX"
echo "   • Diagrammes Mermaid intégrés"
echo "   • Icons optimisés pour projets data"
echo ""