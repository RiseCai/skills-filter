#!/bin/bash
# V0.2 实施阶段 - 环境部署脚本
# 一键部署安全扫描工具链

set -e

echo "========================================"
echo "OpenClaw Skill 认证平台 - 环境部署"
echo "========================================"
echo ""

# 检查系统
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
else
    echo "不支持的操作系统: $OSTYPE"
    exit 1
fi

echo "检测到操作系统: $OS"
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python3 未安装"
    echo "请先安装 Python 3.8+"
    exit 1
fi

PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
echo "✓ Python 版本: $PYTHON_VERSION"

# 检查 Docker
if command -v docker &> /dev/null; then
    echo "✓ Docker 已安装"
    DOCKER_AVAILABLE=true
else
    echo "⚠ Docker 未安装，部分工具将使用本地安装"
    DOCKER_AVAILABLE=false
fi

echo ""
echo "========================================"
echo "开始安装安全扫描工具"
echo "========================================"
echo ""

# 创建虚拟环境
VENV_DIR="$HOME/.openclaw-security-tools"
if [ ! -d "$VENV_DIR" ]; then
    echo "[1/6] 创建虚拟环境..."
    python3 -m venv "$VENV_DIR"
fi

source "$VENV_DIR/bin/activate"

# 升级 pip
echo "[2/6] 升级 pip..."
pip install --quiet --upgrade pip

# 安装 Python 工具
echo "[3/6] 安装 Python 安全工具..."
pip install --quiet semgrep bandit detect-secrets

# 检查安装
echo ""
echo "[4/6] 验证安装..."
echo -n "  Semgrep: "
if command -v semgrep &> /dev/null; then
    semgrep --version | head -1
else
    echo "❌ 安装失败"
fi

echo -n "  Bandit: "
if command -v bandit &> /dev/null; then
    bandit --version | head -1
else
    echo "❌ 安装失败"
fi

echo -n "  Detect-secrets: "
if command -v detect-secrets &> /dev/null; then
    detect-secrets --version
else
    echo "❌ 安装失败"
fi

# Docker 工具
echo ""
echo "[5/6] 拉取 Docker 镜像..."
if [ "$DOCKER_AVAILABLE" = true ]; then
    docker pull --quiet aquasec/trivy:latest && echo "✓ Trivy 镜像"
    docker pull --quiet zricethezav/gitleaks:latest && echo "✓ Gitleaks 镜像"
else
    echo "⚠ 跳过 Docker 镜像（Docker 未安装）"
fi

# 创建工具别名
echo ""
echo "[6/6] 配置环境..."

SHELL_RC=""
if [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
elif [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
fi

if [ -n "$SHELL_RC" ]; then
    # 添加虚拟环境激活
    if ! grep -q "openclaw-security-tools" "$SHELL_RC"; then
        echo "" >> "$SHELL_RC"
        echo "# OpenClaw Skill 安全工具" >> "$SHELL_RC"
        echo 'alias openclaw-security="source $HOME/.openclaw-security-tools/bin/activate"' >> "$SHELL_RC"
    fi
    echo "✓ 已添加别名到 $SHELL_RC"
    echo "  使用: source $HOME/.openclaw-security-tools/bin/activate"
fi

# 创建输出目录
mkdir -p "$HOME/.openclaw-reports"

echo ""
echo "========================================"
echo "部署完成！"
echo "========================================"
echo ""
echo "使用说明:"
echo "1. 激活环境: source $HOME/.openclaw-security-tools/bin/activate"
echo "2. 运行扫描: ./tools/security-scan.sh /path/to/skill"
echo "3. 查看报告: $HOME/.openclaw-reports/"
echo ""
echo "工具清单:"
echo "  - Semgrep: 代码漏洞扫描"
echo "  - Bandit: Python 安全扫描"
echo "  - Detect-secrets: 敏感信息检测"
echo "  - Trivy: 依赖漏洞扫描 (Docker)"
echo "  - Gitleaks: 密钥泄露检测 (Docker)"
echo ""
