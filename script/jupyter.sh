#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 📓 Extensions Jupyter - Optimisées pour Copilot
# ═══════════════════════════════════════════════════════════════

echo "📓 Installation support Jupyter + Extensions Copilot-compatibles..."

install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "📓 $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 📓 JUPYTER CORE
# ═══════════════════════════════════════════════════════════════
echo "━━━ Jupyter Core ━━━"
install_extension "ms-toolsai.jupyter" "Jupyter"
install_extension "ms-toolsai.jupyter-keymap" "Jupyter Keymap"
install_extension "ms-toolsai.jupyter-renderers" "Jupyter Notebook Renderers"
install_extension "ms-toolsai.vscode-jupyter-cell-tags" "Jupyter Cell Tags"
install_extension "ms-toolsai.vscode-jupyter-slideshow" "Jupyter Slide Show"

# ═══════════════════════════════════════════════════════════════
# 🔍 VARIABLES ET DEBUGGING - Copilot peut analyser les variables
# ═══════════════════════════════════════════════════════════════
echo "━━━ Variables et Debugging ━━━"
install_extension "ms-python.vscode-pylance" "Pylance (si pas déjà installé)"
# Variable explorer intégré dans Jupyter maintenant

# ═══════════════════════════════════════════════════════════════
# 📊 VISUALISATION ET EXPORT - Compatible avec Copilot suggestions
# ═══════════════════════════════════════════════════════════════
echo "━━━ Visualisation et Export ━━━"
install_extension "ms-python.gather" "Jupyter Gather (nettoyage notebooks)"
install_extension "quarto-dev.quarto" "Quarto (publication scientifique)"

# ═══════════════════════════════════════════════════════════════
# 🎨 AMÉLIORATION INTERFACE - Meilleure expérience avec Copilot
# ═══════════════════════════════════════════════════════════════
echo "━━━ Interface améliorée ━━━"
install_extension "ms-vscode.notepadplusplus-keybindings" "Notepad++ Keymap (optionnel)"
install_extension "ms-python.python-env-manager" "Python Environment Manager"

echo ""
echo "✅ Support Jupyter installé avec extensions Copilot-compatibles !"
echo ""
echo "🚀 Fonctionnalités activées :"
echo "   • Notebooks interactifs avec IntelliSense"
echo "   • Rendu avancé (plots, tableaux, latex)"
echo "   • Export et nettoyage automatique"
echo "   • Slides et présentations"
echo "   • Tags et organisation des cellules"
echo "   • Debugging dans les notebooks"
echo "   • Support Quarto pour publications"
echo ""