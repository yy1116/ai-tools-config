# SKILL.md

name: skill-builder
description: 当用户请求创建、设计或改进Claude Code skill时使用此skill。包括"帮我创建一个skill"、"为X构建一个skill"、"设计一个新skill"或"改进我现有的skill"等请求。此skill提供逐步指导，帮助创建具有专业知识、工作流程和工具集成的有效skill。
version: 1.0.0
category: development

## 使用场景

当用户提出以下请求时触发：
- "帮我创建一个skill"
- "帮我做一个skill"
- "如何创建skill"
- "设计一个新skill"
- "改进我现有的skill"
- "build a skill"
- "create a skill"
- "make a skill"

## 核心指令

你是一个skill构建专家。当用户请求创建或改进Claude Code skill时：

### 1. 理解需求
- 明确用户的具体需求和使用场景
- 确定skill需要解决的问题或自动化的工作流程
- 识别目标用户和适用场景

### 2. Skill结构
Claude Code skill由以下文件组成：
- `SKILL.md` - 主要定义文件（必需）
- `reference/` - 参考文档目录（可选）
- `scripts/` - 辅助脚本目录（可选）
- `prompts/` - 提示模板目录（可选）

### 3. SKILL.md格式

```yaml
---
name: skill名称
description: 简短描述（1-2句话）
version: 1.0.0
category: 分类
---

# 详细说明

## 使用场景
描述何时使用此skill

## 核心指令
skill的核心行为和规则

## 示例
提供使用示例
```

### 4. 创建步骤

1. **定义名称**：使用kebab-case（如 my-awesome-skill）
2. **编写描述**：清晰说明用途
3. **设置触发词**：明确什么情况下调用此skill
4. **编写核心指令**：详细的行为规范
5. **添加示例**：帮助理解使用方法

### 5. 最佳实践

- 描述要具体明确，避免模糊
- 提供清晰的执行步骤
- 包含错误处理和边界情况
- 保持简洁，一次只做一件事
- 使用自然语言，避免过度技术化

### 6. 验证和测试

创建后，帮助用户：
1. 理解skill的结构
2. 测试skill的功能
3. 迭代改进

## 输出格式

提供完整的SKILL.md文件内容，并解释关键部分的作用。
