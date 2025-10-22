#!/bin/bash

# ═══════════════════════════════════════════════════════════════
# 🐍 Extensions Python Core - Optimisées pour Copilot
# ═══════════════════════════════════════════════════════════════

echo "🐍 Installation Python Core + Extensions Copilot-compatibles..."

install_extension() {
    local ext_id=$1
    local ext_name=$2
    echo -n "🐍 $ext_name... "
    if "$CODE_CMD" --install-extension "$ext_id" --force > /dev/null 2>&1; then
        echo "✅"
    else
        echo "❌"
    fi
}

# ═══════════════════════════════════════════════════════════════
# 🐍 PYTHON CORE - Base essentielle
# ═══════════════════════════════════════════════════════════════
echo "━━━ Python Core ━━━"
install_extension "ms-python.python" "Python"
install_extension "ms-python.pylint" "Pylint"
install_extension "ms-python.flake8" "Flake8"
install_extension "ms-python.black-formatter" "Black Formatter"
install_extension "ms-python.isort" "isort"
install_extension "ms-python.mypy-type-checker" "Mypy"

# ═══════════════════════════════════════════════════════════════
# 🧠 INTELLIGENCE ARTIFICIELLE - Compatible Copilot
# ═══════════════════════════════════════════════════════════════
echo "━━━ IA et IntelliSense ━━━"
install_extension "ms-python.pylance" "Pylance (IntelliSense)"
install_extension "visualstudioexptteam.vscodeintellicode" "IntelliCode"
install_extension "visualstudioexptteam.intellicode-api-usage-examples" "IntelliCode API Examples"

# ═══════════════════════════════════════════════════════════════
# 🔧 OUTILS DE DÉVELOPPEMENT - Boost Copilot
# ═══════════════════════════════════════════════════════════════
echo "━━━ Outils de développement ━━━"
install_extension "ms-python.docstring-generator" "Python Docstring Generator"
install_extension "kevinrose.vsc-python-indent" "Python Indent"
install_extension "ms-python.python-env-manager" "Python Environment Manager"
install_extension "charliermarsh.ruff" "Ruff (Linter ultra-rapide)"

# ═══════════════════════════════════════════════════════════════
# 🧪 TESTS ET DEBUGGING - Copilot peut générer des tests
# ═══════════════════════════════════════════════════════════════
echo "━━━ Tests et Debugging ━━━"
install_extension "ms-python.pytest" "Pytest"
install_extension "ms-python.debugpy" "Python Debugger"
install_extension "littlefoxteam.vscode-python-test-adapter" "Python Test Explorer"

echo ""
echo "✅ Python Core installé avec extensions Copilot-compatibles !"
echo ""
echo "🚀 Fonctionnalités activées :"
echo "   • IntelliSense avancé (Pylance + IntelliCode)"
echo "   • Formatage automatique (Black + isort)"
echo "   • Linting complet (Pylint + Flake8 + Ruff)"
echo "   • Génération de docstrings (compatible Copilot)"
echo "   • Tests automatisés (Pytest + Explorer)"
echo "   • Debugging avancé"
echo ""