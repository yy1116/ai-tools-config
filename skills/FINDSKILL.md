# FINDSKILL

## Description
Claude Code技能发现与管理工具。帮助用户查找、浏览、管理和了解已安装的Claude Code技能。

## Quick Start (快速开始)

### 立即使用
```
/findskill --list               # 列出所有已安装技能
/findskill "搜索关键词"         # 搜索包含关键词的技能
/findskill --detail <技能名>    # 查看技能的详细描述
/findskill --help              # 显示帮助信息
/findskill --stats             # 显示技能统计信息
```

### 使用示例
```bash
# 列出所有技能
/findskill --list

# 搜索包含"sync"的技能
/findskill sync

# 查看特定技能的详细信息
/findskill --detail obsidian-communications-sync

# 统计技能信息
/findskill --stats
```

## Usage (使用方法)

### 完整命令格式
```
/findskill [选项] [搜索关键词]
```

### 可用选项
- `--list`, `-l`: 列出所有已安装技能
- `--detail`, `-d <技能名>`: 查看特定技能的详细描述
- `--search`, `-s <关键词>`: 搜索包含关键词的技能（默认为参数）
- `--stats`, `-S`: 显示技能统计信息
- `--help`, `-h`: 显示帮助信息
- `--verbose`, `-v`: 详细输出模式
- `--export <文件名>`: 导出技能列表到JSON文件
- `--categories`: 按分类列出技能
- `--recent`: 列出最近添加的技能
- `--update`: 检查技能文件更新状态

## 功能特性

### 1. 技能发现
- **全文本搜索**: 在技能名称、描述、标签和内容中搜索关键词
- **模糊匹配**: 支持部分匹配和相似度搜索
- **智能排序**: 根据相关性和使用频率排序结果

### 2. 技能浏览
- **分类浏览**: 按功能类型分类展示技能
- **详细信息**: 显示技能的完整描述、使用方法和示例
- **依赖关系**: 显示技能之间的依赖关系

### 3. 技能管理
- **状态检查**: 检查技能文件的完整性和可访问性
- **更新提示**: 提示长时间未更新的技能
- **冲突检测**: 检测技能名称冲突或重复功能

### 4. 统计报告
- **技能总数**: 已安装技能数量
- **分类统计**: 各类技能的数量分布
- **使用频率**: 技能调用频率统计（如果可用）
- **文件大小**: 技能文件大小分布

## 搜索算法

### 搜索范围
1. **技能文件名**: 精确匹配和部分匹配
2. **技能标题**: Markdown文件中的#标题
3. **技能描述**: Description部分的内容
4. **技能标签**: 文件中可能包含的标签
5. **技能内容**: 整个文件内容的全文搜索

### 搜索优先级
1. **精确匹配**: 文件名或标题完全匹配搜索词
2. **前缀匹配**: 文件名或标题以搜索词开头
3. **关键词匹配**: 描述或内容中包含搜索词
4. **模糊匹配**: 使用Levenshtein距离的相似度匹配

### 排序规则
1. **匹配类型**: 精确匹配 > 前缀匹配 > 关键词匹配 > 模糊匹配
2. **匹配位置**: 标题匹配 > 描述匹配 > 内容匹配
3. **技能大小**: 更详细的技能文件优先
4. **文件时间**: 最近修改的技能优先

## 输出格式

### 列表模式 (`--list`)
```
📚 已安装技能 (共 2 个)

1. 🔍 OBSIDIAN_COMMUNICATIONS_SYNC
   📁 文件: OBSIDIAN_COMMUNICATIONS_SYNC.md
   📝 描述: 将各类沟通内容自动整理并同步到Obsidian笔记项目
   🏷️ 标签: 沟通, obsidian, 同步, 自动化
   📅 修改: 2026-02-28 22:59
   📏 大小: 13.6KB

2. 💡 SOLUTION_FINDER
   📁 文件: SOLUTION_FINDER.md
   📝 描述: 智能解决方案发现与封装工具
   🏷️ 标签: 搜索, github, 解决方案, 工具
   📅 修改: 2026-02-28 20:24
   📏 大小: 9.4KB
```

### 搜索模式 (`/findskill sync`)
```
🔍 搜索 "sync" 的结果 (共 1 个)

1. ⭐ 最佳匹配: OBSIDIAN_COMMUNICATIONS_SYNC
   📁 文件: OBSIDIAN_COMMUNICATIONS_SYNC.md
   📝 描述: 将各类沟通内容自动整理并同步到Obsidian笔记项目
   🎯 匹配: 标题(5), 描述(3), 内容(12)
   📅 修改: 2026-02-28 22:59
   📏 大小: 13.6KB

   📄 预览片段:
   "支持Claude对话历史、客服沟通指南、市场分析文档等多种沟通内容的自动化同步。"
```

### 详细模式 (`--detail obsidian-communications-sync`)
```
📘 技能详细信息: OBSIDIAN_COMMUNICATIONS_SYNC

📁 文件信息
  - 文件名: OBSIDIAN_COMMUNICATIONS_SYNC.md
  - 文件路径: /Users/admin/.claude/skills/OBSIDIAN_COMMUNICATIONS_SYNC.md
  - 文件大小: 13.6KB (13597 字节)
  - 创建时间: 2026-02-28 22:59
  - 修改时间: 2026-02-28 22:59
  - 行数: 约 400 行

📝 技能描述
  将各类沟通内容自动整理并同步到Obsidian笔记项目。支持Claude对话历史、客服沟通指南、
  市场分析文档等多种沟通内容的自动化同步。

🚀 快速开始
  ```
  /obsidian-sync --claude              # 同步Claude对话历史
  /obsidian-sync --downloads           # 扫描Downloads目录
  /obsidian-sync --file <文件路径>     # 同步指定文件
  ```

🔗 相关技能
  - SOLUTION_FINDER: 解决方案发现工具

📊 使用统计
  - 调用次数: 未记录
  - 最近调用: 未知
  - 平均执行时间: 未知

✅ 状态检查
  - 文件完整性: ✓ 完整
  - 可执行性: ✓ 可用
  - 依赖检查: ✓ 无外部依赖
  - 配置检查: ✓ 配置文件存在
```

### 统计模式 (`--stats`)
```
📊 Claude Code技能统计报告
📅 生成时间: 2026-03-01 16:53

📈 总体统计
  - 技能总数: 2
  - 总文件大小: 23.0KB
  - 平均技能大小: 11.5KB
  - 最旧技能: SOLUTION_FINDER (2026-02-28 20:24)
  - 最新技能: OBSIDIAN_COMMUNICATIONS_SYNC (2026-02-28 22:59)

📂 文件大小分布
  - 小型 (<5KB): 0 个
  - 中型 (5-10KB): 1 个 (50.0%)
  - 大型 (10-20KB): 1 个 (50.0%)
  - 超大型 (>20KB): 0 个

🕒 时间分布
  - 24小时内: 1 个 (50.0%)
  - 7天内: 1 个 (50.0%)
  - 30天内: 2 个 (100.0%)
  - 更早: 0 个

📋 内容分析
  - 平均行数: 约 250 行
  - 代码块数量: 平均 8 个/技能
  - 示例数量: 平均 5 个/技能
  - 配置项: 平均 3 个/技能

🔍 热门关键词
  1. 同步 (出现 15 次)
  2. 搜索 (出现 12 次)
  3. 工具 (出现 10 次)
  4. 自动化 (出现 8 次)
  5. 沟通 (出现 7 次)

⚠️ 维护建议
  - 所有技能均在30天内更新，状态良好
  - 建议为技能添加使用统计功能
  - 考虑添加技能分类标签系统
```

## 技术实现

### 文件扫描
```python
import os
import json
from pathlib import Path
from datetime import datetime
import re

def scan_skills(skills_dir="~/.claude/skills"):
    """扫描技能目录，返回技能列表"""
    skills_dir = Path(skills_dir).expanduser()
    skills = []

    for file_path in skills_dir.glob("*.md"):
        skill = analyze_skill_file(file_path)
        skills.append(skill)

    return skills

def analyze_skill_file(file_path):
    """分析技能文件，提取元数据"""
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 提取基本信息
    skill_name = file_path.stem
    file_size = file_path.stat().st_size
    mod_time = datetime.fromtimestamp(file_path.stat().st_mtime)

    # 提取标题
    title_match = re.search(r'^#\s+(.+)$', content, re.MULTILINE)
    title = title_match.group(1) if title_match else skill_name

    # 提取描述
    desc_match = re.search(r'## Description\s*\n(.+?)(?:\n##|\n#|\n```|\Z)', content, re.DOTALL | re.IGNORECASE)
    description = desc_match.group(1).strip() if desc_match else ""

    return {
        'name': skill_name,
        'title': title,
        'description': description,
        'file_path': str(file_path),
        'file_size': file_size,
        'mod_time': mod_time,
        'content': content
    }
```

### 搜索功能
```python
def search_skills(skills, query, max_results=10):
    """搜索技能"""
    results = []

    for skill in skills:
        score = calculate_match_score(skill, query)
        if score > 0:
            results.append((skill, score))

    # 按匹配分数排序
    results.sort(key=lambda x: x[1], reverse=True)

    return [r[0] for r in results[:max_results]]

def calculate_match_score(skill, query):
    """计算技能与查询词的匹配分数"""
    query_lower = query.lower()
    score = 0

    # 文件名匹配
    if skill['name'].lower() == query_lower:
        score += 100
    elif skill['name'].lower().startswith(query_lower):
        score += 50
    elif query_lower in skill['name'].lower():
        score += 30

    # 标题匹配
    if 'title' in skill:
        if skill['title'].lower() == query_lower:
            score += 80
        elif query_lower in skill['title'].lower():
            score += 40

    # 描述匹配
    if 'description' in skill and query_lower in skill['description'].lower():
        score += 20

    # 内容匹配
    if 'content' in skill:
        content_lower = skill['content'].lower()
        count = content_lower.count(query_lower)
        score += min(count * 5, 30)  # 最多加30分

    return score
```

### 分类系统
```python
def categorize_skill(skill):
    """根据内容自动分类技能"""
    content = skill.get('content', '').lower()

    categories = []

    # 根据关键词分类
    if any(word in content for word in ['搜索', '查找', '发现', 'search', 'find']):
        categories.append('search-tools')

    if any(word in content for word in ['同步', '备份', '导入', '导出', 'sync', 'backup']):
        categories.append('sync-tools')

    if any(word in content for word in ['自动化', '脚本', '流程', 'automation', 'script']):
        categories.append('automation')

    if any(word in content for word in ['分析', '统计', '报告', 'analytics', 'stats']):
        categories.append('analytics')

    if any(word in content for word in ['沟通', '对话', '客服', 'communication']):
        categories.append('communication')

    if any(word in content for word in ['github', 'git', '仓库', 'repository']):
        categories.append('git-tools')

    if any(word in content for word in ['配置', '设置', '管理', 'configure', 'manage']):
        categories.append('management')

    # 如果没有匹配到分类，使用默认分类
    if not categories:
        categories.append('general')

    return categories
```

## 配置选项

### 环境变量
```bash
export FINDSKILL_MAX_RESULTS=20        # 最大搜索结果数
export FINDSKILL_SKILLS_DIR="~/.claude/skills"  # 技能目录路径
export FINDSKILL_CACHE_ENABLED=true    # 启用缓存
export FINDSKILL_CACHE_TTL=3600        # 缓存有效期(秒)
```

### 配置文件
`~/.claude/findskill_config.json`
```json
{
  "skills_dir": "~/.claude/skills",
  "max_results": 20,
  "enable_cache": true,
  "cache_ttl": 3600,
  "default_view": "list",
  "sort_by": "name",
  "sort_order": "asc",
  "highlight_matches": true,
  "show_preview": true,
  "preview_length": 200,
  "categories": {
    "search-tools": "搜索工具",
    "sync-tools": "同步工具",
    "automation": "自动化工具",
    "analytics": "分析工具",
    "communication": "沟通工具",
    "git-tools": "Git工具",
    "management": "管理工具",
    "general": "通用工具"
  }
}
```

## 使用示例

### 示例1: 查找所有同步相关技能
```bash
/findskill sync
```

**预期输出**:
```
🔍 搜索 "sync" 的结果 (共 1 个)

1. ⭐ OBSIDIAN_COMMUNICATIONS_SYNC
   描述: 将各类沟通内容自动整理并同步到Obsidian笔记项目
   文件: OBSIDIAN_COMMUNICATIONS_SYNC.md
   大小: 13.6KB | 修改: 2026-02-28

   使用命令:
   /obsidian-sync --claude      # 同步Claude对话历史
   /obsidian-sync --downloads   # 扫描Downloads目录
```

### 示例2: 查看技能详细信息
```bash
/findskill --detail solution-finder
```

### 示例3: 导出技能列表
```bash
/findskill --export skills.json
```

### 示例4: 按分类浏览
```bash
/findskill --categories
```

**预期输出**:
```
📂 技能分类浏览

🔍 搜索工具 (1个)
  - SOLUTION_FINDER: 智能解决方案发现与封装工具

🔄 同步工具 (1个)
  - OBSIDIAN_COMMUNICATIONS_SYNC: 沟通内容同步到Obsidian

📊 分析工具 (0个)
📨 沟通工具 (0个)
🔧 自动化工具 (0个)
📁 Git工具 (0个)
⚙️ 管理工具 (0个)
📦 通用工具 (0个)
```

## 高级功能

### 1. 技能健康检查
```bash
/findskill --health
```
检查所有技能文件的完整性、依赖关系和配置状态。

### 2. 技能依赖分析
```bash
/findskill --deps
```
分析技能之间的依赖关系，显示技能调用图。

### 3. 技能使用统计
```bash
/findskill --usage
```
显示技能的使用频率和调用统计（需要启用使用跟踪）。

### 4. 技能模板生成
```bash
/findskill --template <技能名>
```
生成新技能的模板文件。

## 集成建议

### 与Claude Code深度集成
1. **自动完成**: 输入`/`时自动提示可用技能
2. **使用统计**: 记录技能调用频率和执行时间
3. **技能推荐**: 基于使用历史推荐相关技能
4. **冲突检测**: 检测技能名称冲突和功能重叠

### 与外部工具集成
1. **Git集成**: 将技能目录作为Git仓库管理
2. **备份集成**: 自动备份技能文件和配置
3. **同步集成**: 在多台设备间同步技能配置
4. **分享平台**: 导出技能到社区分享

## 维护与更新

### 定期维护任务
1. **清理过期技能**: 删除长时间未使用的技能
2. **更新技能索引**: 重建搜索索引以优化性能
3. **检查依赖更新**: 检查外部依赖的更新状态
4. **优化文件结构**: 整理技能目录结构

### 性能优化
- **缓存机制**: 缓存技能元数据，减少文件IO
- **增量更新**: 只扫描有变化的技能文件
- **并行处理**: 多线程处理大型技能目录
- **索引优化**: 为频繁搜索的关键词创建索引

## 故障排除

### 常见问题

#### 问题1: 找不到技能目录
```
错误: 技能目录不存在: ~/.claude/skills
```

**解决方案**:
```bash
# 创建技能目录
mkdir -p ~/.claude/skills

# 或指定其他目录
export FINDSKILL_SKILLS_DIR="/path/to/skills"
/findskill --list
```

#### 问题2: 技能文件格式错误
```
警告: 技能文件格式错误: example.md
```

**解决方案**:
```bash
# 检查文件格式
head -20 ~/.claude/skills/example.md

# 修复文件格式（需符合技能模板）
```

#### 问题3: 搜索性能慢
```
提示: 搜索耗时较长，建议启用缓存
```

**解决方案**:
```bash
# 启用缓存
export FINDSKILL_CACHE_ENABLED=true

# 或减少搜索范围
/findskill --max-results 10 "关键词"
```

### 调试模式
```bash
# 启用详细输出
/findskill --verbose --list

# 调试搜索算法
export FINDSKILL_DEBUG=true
/findskill "搜索词"
```

## 扩展开发

### 添加新搜索算法
```python
class AdvancedSkillSearch:
    """高级技能搜索算法"""

    def __init__(self):
        self.index = self.build_index()

    def build_index(self):
        """构建搜索索引"""
        # 实现倒排索引、向量搜索等高级功能
        pass

    def semantic_search(self, query):
        """语义搜索"""
        # 使用词向量或嵌入模型进行语义搜索
        pass
```

### 添加插件系统
```python
class FindSkillPlugin:
    """FindSkill插件基类"""

    def __init__(self, findskill):
        self.findskill = findskill

    def register_commands(self):
        """注册插件命令"""
        pass

    def process_result(self, results):
        """处理搜索结果"""
        return results
```

### 添加Web界面
```python
# 使用Flask或FastAPI创建Web界面
from flask import Flask, render_template, jsonify

app = Flask(__name__)

@app.route('/skills')
def list_skills():
    skills = findskill.scan_skills()
    return jsonify(skills)

@app.route('/search/<query>')
def search_skills(query):
    results = findskill.search_skills(query)
    return jsonify(results)
```

## 相关技能

- **SOLUTION_FINDER**: 外部解决方案发现工具
- **SKILL_MANAGER**: 技能安装、更新和删除管理
- **CODE_SEARCH**: 代码库搜索和分析工具
- **DOCUMENTATION**: 文档生成和维护工具

## 未来发展

### 短期计划
1. **技能评分系统**: 基于使用频率和用户反馈评分技能
2. **技能推荐系统**: 基于用户行为推荐相关技能
3. **技能市场**: 在线技能分享和下载平台

### 中期计划
1. **技能组合**: 将多个技能组合成工作流
2. **技能测试**: 自动化测试技能功能和性能
3. **技能版本管理**: 支持技能版本控制和回滚

### 长期计划
1. **AI技能生成**: 基于需求描述自动生成技能
2. **技能优化**: 自动优化技能性能和用户体验
3. **跨平台技能**: 支持在不同平台间共享技能

---

**注意**: 本技能需要读取`~/.claude/skills/`目录中的技能文件。请确保有适当的文件读取权限。对于大型技能库，建议启用缓存以提升性能。

*最后更新: 2026-03-01*
*版本: 1.0*
*作者: Claude Code*