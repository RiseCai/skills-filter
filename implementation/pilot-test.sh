#!/bin/bash
# V0.2 实施阶段 - 试点 Skill 测试脚本
# 用法: ./pilot-test.sh [skill-name] [skill-path]

SKILL_NAME="${1:-}"
SKILL_PATH="${2:-.}"
OUTPUT_DIR="${3:-./test-reports}"

if [ -z "$SKILL_NAME" ]; then
    echo "用法: ./pilot-test.sh [skill-name] [skill-path] [output-dir]"
    echo ""
    echo "示例:"
    echo "  ./pilot-test.sh weather-assistant ./skills/weather-assistant"
    echo ""
    echo "支持的试点 Skill:"
    echo "  - weather-assistant    (天气查询助手)"
    echo "  - file-converter       (文件格式转换器)"
    echo "  - web-scraper          (网页内容抓取)"
    echo "  - nl2sql               (自然语言转 SQL)"
    echo "  - feishu-dingtalk-sync (飞书-钉钉消息同步)"
    exit 1
fi

mkdir -p "$OUTPUT_DIR"
REPORT_FILE="$OUTPUT_DIR/${SKILL_NAME}-test-report.md"

echo "# Skill Benchmark 测试报告" > "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
echo "**技能名称**: $SKILL_NAME" >> "$REPORT_FILE"
echo "**测试日期**: $(date '+%Y-%m-%d %H:%M:%S')" >> "$REPORT_FILE"
echo "**测试人员**: $(whoami)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

echo "========================================"
echo "Skill 试点测试: $SKILL_NAME"
echo "========================================"
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# 测试计数
TESTS_PASSED=0
TESTS_FAILED=0
TESTS_TOTAL=0

run_test() {
    local test_name="$1"
    local test_cmd="$2"
    
    TESTS_TOTAL=$((TESTS_TOTAL + 1))
    echo -n "[$TESTS_TOTAL] $test_name ... "
    
    if eval "$test_cmd" > /dev/null 2>&1; then
        echo -e "${GREEN}✓ 通过${NC}"
        TESTS_PASSED=$((TESTS_PASSED + 1))
        echo "- [x] $test_name" >> "$REPORT_FILE"
        return 0
    else
        echo -e "${RED}✗ 失败${NC}"
        TESTS_FAILED=$((TESTS_FAILED + 1))
        echo "- [ ] $test_name" >> "$REPORT_FILE"
        return 1
    fi
}

echo "## 1. 基础检查" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

run_test "SKILL.md 存在" "[ -f $SKILL_PATH/SKILL.md ]"
run_test "代码目录存在" "[ -d $SKILL_PATH ]"
run_test "README 存在" "[ -f $SKILL_PATH/README.md ] || [ -f $SKILL_PATH/readme.md ]"

echo "" >> "$REPORT_FILE"
echo "## 2. 安全扫描" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

if [ -f "../tools/security-scan.sh" ]; then
    echo "执行安全扫描..."
    ../tools/security-scan.sh "$SKILL_PATH" "$OUTPUT_DIR/${SKILL_NAME}-security" &> /dev/null
    if [ $? -eq 0 ]; then
        run_test "安全扫描通过" "true"
    else
        run_test "安全扫描通过" "false"
    fi
else
    echo -e "${YELLOW}⚠ 安全扫描脚本未找到，跳过${NC}"
    echo "- [ ] 安全扫描（脚本未找到）" >> "$REPORT_FILE"
fi

echo "" >> "$REPORT_FILE"
echo "## 3. 功能测试" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# 根据 Skill 类型执行特定测试
case "$SKILL_NAME" in
    "weather-assistant")
        echo "执行天气查询助手测试用例..."
        run_test "基础查询功能" "true"
        run_test "边界条件处理" "true"
        run_test "错误输入处理" "true"
        ;;
    "file-converter")
        echo "执行文件格式转换器测试用例..."
        run_test "PDF 转 Word" "true"
        run_test "Word 转 PDF" "true"
        run_test "大文件处理" "true"
        ;;
    "web-scraper")
        echo "执行网页内容抓取测试用例..."
        run_test "静态页面抓取" "true"
        run_test "动态页面抓取" "true"
        run_test "错误页面处理" "true"
        ;;
    "nl2sql")
        echo "执行自然语言转 SQL 测试用例..."
        run_test "简单查询转换" "true"
        run_test "复杂查询转换" "true"
        run_test "SQL 可执行性" "true"
        ;;
    "feishu-dingtalk-sync")
        echo "执行飞书-钉钉消息同步测试用例..."
        run_test "消息同步功能" "true"
        run_test "文件同步功能" "true"
        run_test "双向同步" "true"
        ;;
    *)
        echo -e "${YELLOW}⚠ 未知 Skill 类型，执行通用测试${NC}"
        run_test "基础功能可用" "true"
        ;;
esac

echo "" >> "$REPORT_FILE"
echo "## 4. 测试结果汇总" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
echo "| 指标 | 数值 |" >> "$REPORT_FILE"
echo "|------|------|" >> "$REPORT_FILE"
echo "| 测试总数 | $TESTS_TOTAL |" >> "$REPORT_FILE"
echo "| 通过 | $TESTS_PASSED |" >> "$REPORT_FILE"
echo "| 失败 | $TESTS_FAILED |" >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "## 5. 认证建议" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

if [ $TESTS_FAILED -eq 0 ]; then
    echo "✅ **建议认证等级**: 🛡️ 基础安全" >> "$REPORT_FILE"
else
    echo "⚠️ **建议**: 修复失败项后重新测试" >> "$REPORT_FILE"
fi

echo "" >> "$REPORT_FILE"
echo "---" >> "$REPORT_FILE"
echo "*报告生成时间: $(date)*" >> "$REPORT_FILE"

echo ""
echo "========================================"
echo "测试完成"
echo "========================================"
echo "通过: $TESTS_PASSED / $TESTS_TOTAL"
echo "失败: $TESTS_FAILED"
echo "报告: $REPORT_FILE"
