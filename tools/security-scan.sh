#!/bin/bash
# Skill 安全扫描脚本
# 用法: ./security-scan.sh /path/to/skill

SKILL_PATH="${1:-.}"
OUTPUT_DIR="${2:-./security-reports}"
mkdir -p "$OUTPUT_DIR"

echo "========================================"
echo "OpenClaw Skill 安全扫描"
echo "目标: $SKILL_PATH"
echo "输出: $OUTPUT_DIR"
echo "========================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 计数器
HIGH_RISK=0
MEDIUM_RISK=0
LOW_RISK=0

# 1. Semgrep 扫描
echo "[1/5] 运行 Semgrep 代码漏洞扫描..."
if command -v semgrep &> /dev/null; then
    semgrep --config=p/owasp-top-ten \
            --config=p/cwe-top-25 \
            --config=p/security-audit \
            --json \
            --output="$OUTPUT_DIR/semgrep-report.json" \
            "$SKILL_PATH" 2>/dev/null
    
    # 统计高危问题
    HIGH_COUNT=$(cat "$OUTPUT_DIR/semgrep-report.json" | grep -o '"extra":{[^}]*"severity":"ERROR"' | wc -l)
    HIGH_RISK=$((HIGH_RISK + HIGH_COUNT))
    
    if [ "$HIGH_COUNT" -eq 0 ]; then
        echo -e "${GREEN}✓${NC} Semgrep 扫描完成，未发现高危漏洞"
    else
        echo -e "${RED}✗${NC} Semgrep 发现 $HIGH_COUNT 个高危问题"
    fi
else
    echo -e "${YELLOW}⚠${NC} Semgrep 未安装，跳过"
fi
echo ""

# 2. Bandit 扫描（Python）
echo "[2/5] 运行 Bandit Python 安全扫描..."
if command -v bandit &> /dev/null; then
    if find "$SKILL_PATH" -name "*.py" | grep -q .; then
        bandit -r "$SKILL_PATH" -f json -o "$OUTPUT_DIR/bandit-report.json" 2>/dev/null
        bandit -r "$SKILL_PATH" -f screen 2>/dev/null | grep -E "(High|Medium|Low)" || true
        
        HIGH_COUNT=$(cat "$OUTPUT_DIR/bandit-report.json" 2>/dev/null | grep -o '"issue_severity": "HIGH"' | wc -l)
        HIGH_RISK=$((HIGH_RISK + HIGH_COUNT))
        
        if [ "$HIGH_COUNT" -eq 0 ]; then
            echo -e "${GREEN}✓${NC} Bandit 扫描完成，未发现高危问题"
        else
            echo -e "${RED}✗${NC} Bandit 发现 $HIGH_COUNT 个高危问题"
        fi
    else
        echo "未检测到 Python 文件，跳过 Bandit"
    fi
else
    echo -e "${YELLOW}⚠${NC} Bandit 未安装，跳过"
fi
echo ""

# 3. Trivy 依赖扫描
echo "[3/5] 运行 Trivy 依赖漏洞扫描..."
if command -v trivy &> /dev/null || docker images | grep -q trivy; then
    if command -v trivy &> /dev/null; then
        trivy fs --scanners vuln -f json -o "$OUTPUT_DIR/trivy-report.json" "$SKILL_PATH" 2>/dev/null
    else
        docker run --rm -v "$SKILL_PATH:/app" aquasec/trivy:latest fs --scanners vuln -f json /app > "$OUTPUT_DIR/trivy-report.json" 2>/dev/null
    fi
    
    HIGH_COUNT=$(cat "$OUTPUT_DIR/trivy-report.json" 2>/dev/null | grep -o '"Severity": "HIGH"' | wc -l)
    CRITICAL_COUNT=$(cat "$OUTPUT_DIR/trivy-report.json" 2>/dev/null | grep -o '"Severity": "CRITICAL"' | wc -l)
    HIGH_RISK=$((HIGH_RISK + HIGH_COUNT + CRITICAL_COUNT))
    
    if [ "$((HIGH_COUNT + CRITICAL_COUNT))" -eq 0 ]; then
        echo -e "${GREEN}✓${NC} Trivy 扫描完成，未发现高危依赖漏洞"
    else
        echo -e "${RED}✗${NC} Trivy 发现 $CRITICAL_COUNT 个严重、$HIGH_COUNT 个高危漏洞"
    fi
else
    echo -e "${YELLOW}⚠${NC} Trivy 未安装，跳过"
fi
echo ""

# 4. Gitleaks 密钥扫描
echo "[4/5] 运行 Gitleaks 密钥泄露扫描..."
if command -v gitleaks &> /dev/null || docker images | grep -q gitleaks; then
    if command -v gitleaks &> /dev/null; then
        gitleaks detect --source "$SKILL_PATH" -f json -r "$OUTPUT_DIR/gitleaks-report.json" 2>/dev/null || true
    else
        docker run --rm -v "$SKILL_PATH:/app" zricethezav/gitleaks:latest detect --source /app -f json -r /tmp/report.json 2>/dev/null || true
        if [ -f "$SKILL_PATH/../report.json" ]; then
            mv "$SKILL_PATH/../report.json" "$OUTPUT_DIR/gitleaks-report.json"
        fi
    fi
    
    LEAK_COUNT=$(cat "$OUTPUT_DIR/gitleaks-report.json" 2>/dev/null | grep -o '"Description"' | wc -l)
    HIGH_RISK=$((HIGH_RISK + LEAK_COUNT))
    
    if [ "$LEAK_COUNT" -eq 0 ]; then
        echo -e "${GREEN}✓${NC} Gitleaks 扫描完成，未发现密钥泄露"
    else
        echo -e "${RED}✗${NC} Gitleaks 发现 $LEAK_COUNT 个潜在密钥泄露"
    fi
else
    echo -e "${YELLOW}⚠${NC} Gitleaks 未安装，跳过"
fi
echo ""

# 5. 权限检查
echo "[5/5] 检查权限申请合理性..."
if [ -f "$SKILL_PATH/SKILL.md" ]; then
    echo "检测到 SKILL.md，请人工检查权限申请是否符合最小化原则"
    grep -i "permission\|权限" "$SKILL_PATH/SKILL.md" 2>/dev/null || echo "未找到权限声明"
else
    echo -e "${YELLOW}⚠${NC} 未找到 SKILL.md，无法检查权限声明"
fi
echo ""

# 生成摘要报告
echo "========================================"
echo "扫描摘要"
echo "========================================"
echo -e "高危问题总数: ${RED}$HIGH_RISK${NC}"
echo ""

if [ "$HIGH_RISK" -eq 0 ]; then
    echo -e "${GREEN}✓ 通过基础安全认证${NC}"
    echo "报告位置: $OUTPUT_DIR/"
    exit 0
else
    echo -e "${RED}✗ 未通过基础安全认证${NC}"
    echo "请修复高危问题后重新扫描"
    echo "详细报告: $OUTPUT_DIR/"
    exit 1
fi
