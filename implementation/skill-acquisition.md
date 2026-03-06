# 试点 Skill 代码获取清单

## 目标 Skill

需要从 OpenClaw 生态或 GitHub 获取以下 5 个 Skill 的代码：

| 序号 | Skill 名称 | 优先级 | 预期来源 | 状态 |
|------|------------|--------|----------|------|
| 1 | 天气查询助手 | P0 | ClawHub / GitHub | 待获取 |
| 2 | 文件格式转换器 | P1 | ClawHub / GitHub | 待获取 |
| 3 | 网页内容抓取 | P1 | ClawHub / GitHub | 待获取 |
| 4 | 自然语言转 SQL | P2 | ClawHub / GitHub | 待获取 |
| 5 | 飞书-钉钉消息同步 | P2 | ClawHub / GitHub | 待获取 |

---

## 获取渠道

### 渠道 1：ClawHub 官方仓库
- 网址：https://clawhub.com
- 搜索关键词：weather, file-converter, web-scraper, nl2sql, sync
- 筛选条件：OpenClaw 兼容、近期更新、有文档

### 渠道 2：GitHub 搜索

**天气查询助手**
```
关键词：openclaw skill weather
筛选：Language: Python, Updated: >2025-01
```

**文件格式转换器**
```
关键词：openclaw skill pdf converter
筛选：Language: Python, Updated: >2025-01
```

**网页内容抓取**
```
关键词：openclaw skill scraper crawler
筛选：Language: Python, Updated: >2025-01
```

**自然语言转 SQL**
```
关键词：openclaw skill nl2sql sql
筛选：Language: Python, Updated: >2025-01
```

**飞书-钉钉消息同步**
```
关键词：openclaw skill feishu dingtalk sync
筛选：Language: Python, Updated: >2025-01
```

### 渠道 3：社区推荐
- OpenClaw Discord 社区
- 飞书/OpenClaw 用户群
- 开发者直接推荐

---

## 代码评估标准

获取代码后，先进行快速评估：

| 检查项 | 通过标准 | 权重 |
|--------|----------|------|
| 有 SKILL.md | 文件存在且完整 | 必须 |
| 代码可运行 | 有明确的运行方式 | 必须 |
| 功能匹配 | 与试点需求匹配 | 必须 |
| 近期更新 | 6个月内有更新 | 建议 |
| 有测试用例 | 包含测试代码 | 加分 |

---

## 获取记录表

| Skill | 仓库地址 | 获取日期 | 评估结果 | 备注 |
|-------|----------|----------|----------|------|
| 天气查询助手 | | | □ 通过 □ 不通过 | |
| 文件格式转换器 | | | □ 通过 □ 不通过 | |
| 网页内容抓取 | | | □ 通过 □ 不通过 | |
| 自然语言转 SQL | | | □ 通过 □ 不通过 | |
| 飞书-钉钉消息同步 | | | □ 通过 □ 不通过 | |

---

## 备选方案

如果目标 Skill 无法获取，使用以下备选：

| 原Skill | 备选Skill | 备选来源 |
|---------|-----------|----------|
| 天气查询助手 | 汇率查询 | GitHub |
| 文件格式转换器 | 图片压缩 | GitHub |
| 网页内容抓取 | RSS订阅 | GitHub |
| 自然语言转 SQL | 代码生成 | GitHub |
| 飞书-钉钉消息同步 | 邮件发送 | GitHub |

---

## 获取后操作

1. **克隆代码**
   ```bash
   git clone <仓库地址> ./pilot-skills/<skill-name>
   ```

2. **快速验证**
   ```bash
   cd ./pilot-skills/<skill-name>
   ls -la
   cat SKILL.md
   ```

3. **录入飞书表格**
   - 更新「代码仓库」字段
   - 状态设为「待审核」
   - 记录获取日期

4. **通知开发者**
   - 发送邮件/消息告知已纳入试点
   - 说明认证流程和时间安排

---

*文档版本：V1.0*  
*更新日期：2026-03-06*
