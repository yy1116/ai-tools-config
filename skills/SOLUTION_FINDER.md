# SOLUTION_FINDER

## Description
智能解决方案发现与封装工具。当遇到问题时，自动搜索GitHub和全网资源，找到最有效的解决方案，并将其封装为可重用的Claude Code技能。

## Quick Start (快速开始)

### 立即使用
1. **安装GitHub CLI** (可选但推荐):
   ```bash
   brew install gh  # macOS
   gh auth login    # 登录GitHub
   ```

2. **调用技能**:
   ```
   /solution-finder "你的问题描述"
   例如: /solution-finder "如何批量重命名文件"
   ```

3. **自动执行流程**:
   - Claude会分析问题并生成搜索关键词
   - 尝试使用GitHub CLI搜索相关项目
   - 评估找到的解决方案
   - 生成技能文件到`.claude/skills/`目录
   - 提供使用建议

### 如果没有网络权限
1. Claude会提供详细的搜索指令
2. 按照指令手动搜索
3. 将找到的结果反馈给Claude
4. Claude会帮助封装成技能

### 示例输出
```
问题: 如何批量重命名文件

生成的搜索关键词: ['batch rename files', '批量重命名文件', 'rename tool']

找到的解决方案:
1. renameutils - 强大的批量重命名工具
   Stars: 1500 | 评分: 85/100
   地址: https://github.com/...

生成的技能: BATCH_RENAME.md
使用: /batch-rename 查看详细使用方法
```

## Usage
```
/solution-finder <问题描述>
/solution-finder --example
/solution-finder --list
```

## Parameters
- `问题描述`: 需要解决的具体问题描述（如："如何免费阅读财新文章"）
- `--example`: 显示使用示例
- `--list`: 列出已封装的解决方案技能

## Workflow
1. **问题分析**: 解析用户问题，生成搜索关键词和策略
2. **资源搜索**: 自动搜索GitHub、技术博客、Stack Overflow等资源
3. **方案评估**: 基于stars、更新频率、社区活跃度、文档质量等评估解决方案
4. **技能生成**: 将最佳解决方案封装为Claude Code技能（.claude/skills/目录）
5. **应用建议**: 提供解决方案的使用方法和注意事项

## 搜索策略
1. **GitHub搜索关键词**:
   - `问题关键词 + solution`
   - `问题关键词 + tool`
   - `问题关键词 + library`
   - `问题关键词 + bypass` (如涉及付费墙等)
   - 按stars排序，筛选最近1年有更新的项目

2. **全网搜索关键词**:
   - `问题关键词 + 教程`
   - `问题关键词 + 方法`
   - `问题关键词 + 最佳实践`
   - 优先选择技术博客、官方文档、Stack Overflow高票答案

## 评估标准
- ⭐ **有效性**: 解决方案是否真正解决问题
- ⭐ **易用性**: 安装和使用是否简单
- ⭐ **维护性**: 项目是否活跃维护
- ⭐ **安全性**: 是否涉及安全风险
- ⭐ **合法性**: 是否违反服务条款或法律

## 输出格式
生成的技能文件包含：
- 问题描述
- 最佳解决方案
- 安装/使用方法
- 配置说明
- 使用示例
- 注意事项和警告
- 相关资源链接

## Examples

### 示例1: 搜索财新文章阅读方案
```
/solution-finder "如何免费阅读财新文章"
```

**预期输出**:
1. 搜索GitHub: `caixin paywall bypass`, `财新 阅读 工具`
2. 发现项目: `caixin-reader` (假设)
3. 评估: 项目活跃度、stars数、安全性
4. 生成技能: `CAIXIN_READER.md` 包含安装和使用方法

### 示例2: 搜索PDF处理方案
```
/solution-finder "如何批量提取PDF中的表格数据"
```

### 示例3: 搜索API测试工具
```
/solution-finder "最佳API自动化测试工具"

## 生成的技能模板
```markdown
# 解决方案技能模板

## [SOLUTION_NAME]

## Description
[问题描述]的解决方案

## Problem
[详细问题描述]

## Best Solution Found
[发现的解决方案描述]
- 项目名称: [name]
- GitHub: [url]
- Stars: [count]
- 最后更新: [date]

## Installation
```bash
[安装命令]
```

## Usage
```
[使用方法]
```

## Configuration
```json
[配置示例]
```

## Examples
```
[使用示例]
```

## Notes
- ✅ 优势: [优点]
- ⚠️ 注意事项: [注意事项]
- 🚨 警告: [安全/法律警告]
- 🔗 相关资源: [链接]
```

## 注意事项
1. **法律合规**: 自动评估解决方案的合法性，对可能侵权的方案提供警告
2. **安全风险**: 检查代码安全性和依赖安全性
3. **维护状态**: 优先选择活跃维护的项目
4. **文档质量**: 选择文档完整的解决方案
5. **社区支持**: 查看issue和discussion活跃度

## 依赖工具
- WebSearch (用于全网搜索)
- GitHub CLI (用于GitHub搜索)
- 评估算法 (基于多维度评分)

## 开发计划
- [ ] 集成GitHub API搜索
- [ ] 添加解决方案评分系统
- [ ] 支持自定义搜索源
- [ ] 添加解决方案缓存
- [ ] 支持批量问题处理

## 相关技能
- `/research` - 深入研究工具
- `/code-review` - 代码审查
- `/security-check` - 安全检查

## 执行步骤（Claude实际执行流程）
当用户调用`/solution-finder "问题描述"`时，Claude应执行以下步骤：

### 步骤1: 问题分析和关键词生成
1. 解析用户问题，提取核心关键词
2. 生成中英文搜索关键词组合
3. 确定问题类型（工具类、教程类、代码类、配置类等）

### 步骤2: 搜索执行
**方案A（有网络权限时）**:
1. 使用WebSearch工具搜索关键词组合
2. 使用GitHub CLI（如可用）搜索GitHub项目
3. 收集前10个相关结果

**方案B（无网络权限时）**:
1. 提供详细的搜索指令给用户：
   ```bash
   # GitHub搜索
   # 浏览器访问: https://github.com/search?q=关键词&type=repositories&sort=stars

   # 全网搜索
   # 使用搜索引擎搜索: "关键词 教程"、"关键词 解决方案"
   ```
2. 指导用户如何评估结果

### 步骤3: 结果分析和评估
1. 对每个结果进行评估：
   - 相关性评分（1-5分）
   - 有效性评估（能否解决问题）
   - 易用性评估（安装使用复杂度）
   - 维护状态（最近更新、issues响应）
   - 安全性检查（是否有已知风险）
   - 合法性检查（是否合规）

2. 选择综合评分最高的1-3个解决方案

### 步骤4: 技能封装
1. 根据解决方案类型选择技能模板
2. 填充技能内容：
   - 问题描述
   - 解决方案详情
   - 安装步骤
   - 使用示例
   - 注意事项
3. 生成技能文件名（英文大写+下划线格式）
4. 保存到`.claude/skills/`目录

### 步骤5: 结果展示
1. 显示找到的最佳解决方案
2. 提供生成的技能文件路径
3. 给出使用建议
4. 提示潜在风险和注意事项

## 技能模板库
根据解决方案类型，使用不同的技能模板：

### 模板1: GitHub项目类
```markdown
# [PROJECT_NAME_SKILL]

## Description
使用[项目名]解决[问题描述]

## GitHub
- 项目地址: [github_url]
- Stars: [stars]
- 最后更新: [last_updated]
- 主要语言: [language]

## Installation
```bash
[安装命令]
```

## Usage
```
[基本使用方法]
```

## Examples
```bash
[具体示例]
```

## Configuration
```json
[配置文件示例]
```

## Notes
- ✅ 优势: [项目优点]
- ⚠️ 注意事项: [使用注意]
- 🚨 警告: [安全警告]
- 🔧 故障排除: [常见问题解决]
```

### 模板2: 命令行工具类
```markdown
# [TOOL_NAME_SKILL]

## Description
使用[工具名]命令行工具解决[问题描述]

## Installation
```bash
# macOS
brew install [tool_name]

# Linux
apt-get install [tool_name]

# 通用
curl -sSL [install_url] | bash
```

## Usage
```
[tool_name] [options] [arguments]
```

## 常用命令
```bash
# 示例1: [功能1]
[tool_name] command1

# 示例2: [功能2]
[tool_name] command2 --option value
```

## 配置说明
[配置文件路径和格式说明]
```

### 模板3: 代码片段类
```markdown
# [CODE_SNIPPET_SKILL]

## Description
使用代码片段解决[问题描述]

## 适用场景
- [场景1]
- [场景2]

## 代码实现
```[language]
[完整代码]
```

## 使用方法
1. [步骤1]
2. [步骤2]
3. [步骤3]

## 参数说明
- `param1`: [说明]
- `param2`: [说明]

## 示例
```[language]
[使用示例]
```
```

## 实际案例演示
以下是一个完整的执行示例：

**用户输入**: `/solution-finder "如何批量重命名文件"`

**Claude执行**:
1. 生成关键词: `batch rename files`, `批量重命名`, `rename tool`
2. 搜索GitHub: `github search "batch rename" sort:stars`
3. 找到项目: `renameutils`, `mmv`, `qmv`
4. 评估选择: `renameutils` (stars最多，文档完整)
5. 生成技能: `BATCH_RENAME.md`
6. 输出结果和技能使用说明

## 自动化增强建议
要完全自动化本技能，建议：

1. **配置GitHub Token**:
   ```bash
   export GITHUB_TOKEN=your_token
   ```

2. **安装依赖工具**:
   ```bash
   # GitHub CLI
   brew install gh

   # 网页抓取工具
   pip install beautifulsoup4 requests
   ```

3. **创建搜索脚本**:
   ```python
   # search_solutions.py
   import sys
   import requests
   # ... 实现搜索逻辑
   ```

## 测试方法
测试本技能是否正常工作：
```bash
# 测试简单问题
/solution-finder "如何查看CPU使用率"

# 测试复杂问题
/solution-finder "如何监控网站可用性并发送报警"
```

---

**注意**: 本技能需要网络访问权限和适当的API密钥（如GitHub Token）以获得最佳效果。在没有网络访问权限时，本技能将提供搜索策略和评估标准，由用户手动执行搜索。