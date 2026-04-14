# SKILL.md

name: skill-finder
description: 当用户遇到问题或有新需求时，首先搜索现有skill是否已存在。如果找不到，再搜索全网最佳解决方案，最后考虑封装为新skill。
version: 1.0.0
category: management

## 使用场景

当用户：
- 遇到新问题或任务
- 请求帮助完成某事
- 提到需要做某件事
- 询问如何实现某功能

## 工作流程

### 第一步：检查现有Skill
首先检查本地已安装的skill：
1. 使用 findskill list 查看所有已安装skill
2. 使用 findskill search <关键词> 搜索相关skill
3. 如果找到匹配的skill，直接使用

### 第二步：搜索CCPM Registry
使用 skills-search skill 从CCPM注册表搜索：
- 搜索与任务相关的已发布skill
- 评估找到的skill是否满足需求
- 如果找到可直接安装使用

### 第三步：全网搜索解决方案
如果前两步都没找到：
- 使用 websearch 搜索最佳解决方案
- 使用 codesearch 搜索代码示例
- 评估哪种方案最适合用户需求

### 第四步：创建新Skill
如果确实没有现成解决方案：
- 使用 skill-builder 或 skill-creator 创建新skill
- 将解决方案封装为可重用skill
- 避免未来重复解决相同问题

## 决策优先级

1. 本地已有skill → 直接使用
2. CCPM注册表有 → 安装使用
3. 全网有成熟方案 → 使用方案
4. 无现成方案 → 创建新skill

## 关键原则

- **先查找，再创造**：避免重复造轮子
- **找到即用**：优先使用现成解决方案
- **封装复用**：解决过的问题要做成skill
- **持续积累**：随使用丰富skill库
