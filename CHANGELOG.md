# Changelog

所有重要变更都将记录在此文件中。

格式基于 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.0.0/)，
版本号遵循 [Semantic Versioning](https://semver.org/lang/zh-CN/)。

## [Unreleased]

### Added
- 添加飞书 CSV 导入模板和示例数据
- 添加试点测试脚本 (pilot-test.sh)
- 添加实施阶段操作手册

## [0.2.0] - 2026-03-06

### Added
- 添加项目管理文档 (PROJECT.md)
- 添加贡献指南 (CONTRIBUTING.md)
- 添加 GitHub Actions 工作流
  - 安全扫描自动化
  - 文档检查
- 添加 Issue 模板
  - Bug 报告
  - 功能请求
  - 认证申请
- 添加实施阶段文档
  - 飞书多维表格搭建指南
  - 首批试点 Skill 清单
  - 试点执行计划

### Changed
- 更新 README，完善项目结构说明
- 标记 V0.1 设计阶段完成，进入 V0.2 实施阶段

## [0.1.0] - 2026-03-06

### Added
- 初始化项目，建立基础文档体系
- 添加技能信息收集表字段设计（01-skill-collection-schema.md）
- 添加技能分类体系 V1.0（02-skill-taxonomy-v1.md）
  - 6 大功能领域
  - 30+ 细分类别
  - 使用场景与成熟度标签
- 添加安全扫描工具链方案（03-security-toolchain.md）
  - 6 款开源工具选型
  - CI/CD 集成方案
  - 三级认证评分标准
- 添加 Benchmark 测试集 V1.0（04-benchmark-test-suite.md）
  - 5 维度评分体系
  - 5 个试点技能测试用例
  - 测试执行流程与报告模板
- 添加技能认证标准文档（05-skill-certification-standard.md）
  - 三级认证体系（基础安全/隐私合规/企业级）
  - 认证流程与要求
  - 开发者自查清单
- 添加项目 README 与 CHANGELOG

