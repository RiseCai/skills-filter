# 贡献指南

感谢你对 OpenClaw Skill 认证平台的关注！

## 如何贡献

### 报告问题

如果你发现了问题或有改进建议：

1. 检查是否已有相关 Issue
2. 创建新 Issue，使用对应模板
3. 清晰描述问题，提供复现步骤

### 提交代码

1. Fork 本仓库
2. 创建特性分支：`git checkout -b feature/xxx`
3. 提交更改：`git commit -m "feat: xxx"`
4. 推送分支：`git push origin feature/xxx`
5. 创建 Pull Request

### 提交规范

**Commit Message 格式：**
```
类型: 简短描述

详细说明（可选）
```

**类型：**
- `feat`: 新功能
- `fix`: 修复
- `docs`: 文档
- `style`: 格式调整
- `refactor`: 重构
- `test`: 测试
- `chore`: 构建/工具

**示例：**
```
feat: 添加飞书多维表格导入脚本

支持从 CSV 批量导入 Skill 信息
```

## 开发流程

### 分支策略

- `main`: 稳定版本
- `develop`: 开发分支
- `feature/*`: 特性分支
- `hotfix/*`: 紧急修复

### 发布流程

1. 更新版本号
2. 更新 CHANGELOG.md
3. 创建 Release
4. 合并到 main

## 代码规范

- 脚本使用 Bash/Python
- 文档使用 Markdown
- 添加必要的注释
- 保持向后兼容

## 联系我们

- Issue: https://github.com/RiseCai/skills-filter/issues
- 邮件: cert@openclaw.ai
