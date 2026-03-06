# OpenClaw Skill 认证平台

> 一个面向 OpenClaw 生态的 Skill 分类、认证与交易平台的基础设施

---

## 📚 文档目录

| 序号 | 文档 | 说明 |
|------|------|------|
| 01 | [技能信息收集表字段设计](docs/01-skill-collection-schema.md) | 飞书多维表格字段定义 |
| 02 | [技能分类体系 V1.0](docs/02-skill-taxonomy-v1.md) | 6大领域 + 30细分类别 |
| 03 | [安全扫描工具链](docs/03-security-toolchain.md) | 开源工具选型与集成方案 |
| 04 | [Benchmark 测试集](docs/04-benchmark-test-suite.md) | 5维度评分 + 试点用例 |
| 05 | [技能认证标准](docs/05-skill-certification-standard.md) | 开发者认证规范 |

---

## 🚀 快速开始

### 1. 搭建技能收集表

参考 [01-skill-collection-schema.md](docs/01-skill-collection-schema.md) 在飞书多维表格中创建字段。

### 2. 部署安全扫描

```bash
# 安装核心工具
pip install semgrep bandit detect-secrets
docker pull aquasec/trivy:latest
docker pull zricethezav/gitleaks:latest

# 扫描示例
semgrep --config=auto /path/to/skill
```

详见 [03-security-toolchain.md](docs/03-security-toolchain.md)

### 3. 执行 Benchmark 测试

参考 [04-benchmark-test-suite.md](docs/04-benchmark-test-suite.md) 中的测试用例和评分标准。

---

## 📁 仓库结构

```
skills-filter/
├── docs/                    # 核心文档
│   ├── 01-skill-collection-schema.md
│   ├── 02-skill-taxonomy-v1.md
│   ├── 03-security-toolchain.md
│   ├── 04-benchmark-test-suite.md
│   └── 05-skill-certification-standard.md
├── templates/               # 模板文件
│   ├── data-processing-declaration.md  # 数据处理声明
│   ├── security-self-assessment.md     # 安全自评问卷
│   └── benchmark-report.md             # 测试报告模板
├── tools/                   # 工具脚本
│   └── security-scan.sh     # 一键安全扫描
├── .github/                 # GitHub 配置
│   ├── workflows/           # CI/CD 工作流
│   └── ISSUE_TEMPLATE/      # Issue 模板
├── README.md
├── CHANGELOG.md
├── PROJECT.md               # 项目管理
└── CONTRIBUTING.md          # 贡献指南
```

---

## 🎯 项目阶段

| 阶段 | 状态 | 目标 |
|------|------|------|
| 设计阶段 | ✅ 完成 | 完成认证体系设计 |
| 实施阶段 | 🔄 待启动 | 搭建基础设施，跑通首批 Skill |
| 运营阶段 | ⏳ 未开始 | 开放开发者入驻，持续运营 |

---

## 🤝 参与贡献

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/xxx`)
3. 提交更改 (`git commit -am 'Add xxx'`)
4. 推送分支 (`git push origin feature/xxx`)
5. 创建 Pull Request

---

## 📄 许可证

MIT License

---

## 📮 联系我们

- 问题反馈：[Issues](https://github.com/RiseCai/skills-filter/issues)
- 认证咨询：cert@openclaw.ai
