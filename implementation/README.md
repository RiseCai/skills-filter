# V0.2 实施阶段 - 操作手册

## 快速开始

### 1. 搭建飞书多维表格

```bash
# 步骤 1: 查看详细指南
cat implementation/01-feishu-table-setup.md

# 步骤 2: 使用 CSV 模板导入示例数据
# 在飞书多维表格中导入 implementation/feishu-import-sample.csv
```

### 2. 部署安全扫描环境

```bash
# 一键部署
cd implementation
./setup-environment.sh

# 激活环境
source ~/.openclaw-security-tools/bin/activate
```

### 3. 执行试点测试

```bash
# 测试天气查询助手
cd implementation
./pilot-test.sh weather-assistant /path/to/weather-skill

# 查看报告
cat test-reports/weather-assistant-test-report.md
```

---

## 日常操作流程

### 新 Skill 入库流程

1. **开发者提交**
   - 填写数据处理声明
   - 提交到 GitHub Issue（使用认证申请模板）

2. **运营录入**
   - 在飞书多维表格添加记录
   - 状态设为「待审核」
   - 分配审核人员

3. **安全扫描**
   ```bash
   ./tools/security-scan.sh /path/to/skill
   ```

4. **Benchmark 测试**
   ```bash
   ./implementation/pilot-test.sh skill-name /path/to/skill
   ```

5. **结果录入**
   - 更新飞书表格评分和状态
   - 上传认证报告

6. **通知开发者**
   - 通过：通知上架
   - 不通过：反馈问题清单

---

## 目录索引

| 文档 | 用途 |
|------|------|
| `01-feishu-table-setup.md` | 飞书表格搭建详细步骤 |
| `02-pilot-skills.md` | 试点 Skill 清单和测试用例 |
| `03-execution-plan.md` | 6周执行计划 |
| `setup-environment.sh` | 环境部署脚本 |
| `pilot-test.sh` | 试点测试脚本 |
| `feishu-import-sample.csv` | 示例数据导入模板 |

---

## 常见问题

**Q: 飞书表格字段太多，可以简化吗？**  
A: 可以先创建核心字段（1-20号），后续按需添加。

**Q: 安全扫描工具安装失败？**  
A: 检查 Python 版本（需 3.8+），或使用 Docker 方案。

**Q: 如何添加新的试点 Skill？**  
A: 在 `02-pilot-skills.md` 中添加，并在 `pilot-test.sh` 中添加测试用例。

---

*最后更新: 2026-03-06*
