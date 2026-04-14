# OBSIDIAN_COMMUNICATIONS_SYNC

## Description
将各类沟通内容自动整理并同步到Obsidian笔记项目。支持Claude对话历史、客服沟通指南、市场分析文档等多种沟通内容的自动化同步。

## Quick Start (快速开始)

### 立即使用
1. **同步Claude对话历史**:
   ```bash
   /obsidian-sync --claude
   ```

2. **同步指定沟通文件**:
   ```bash
   /obsidian-sync --file /path/to/communication.md
   ```

3. **批量同步Downloads目录中的沟通文件**:
   ```bash
   /obsidian-sync --downloads
   ```

4. **查看帮助**:
   ```bash
   /obsidian-sync --help
   ```

## Usage (使用方法)

### 完整命令格式
```
/obsidian-sync [选项] [参数]
```

### 可用选项
- `--claude`: 同步Claude Code对话历史到Obsidian
- `--file <文件路径>`: 同步指定的沟通文件到Obsidian
- `--downloads`: 扫描Downloads目录中的沟通文件并同步
- `--list`: 列出已发现的沟通文件
- `--status`: 显示同步状态
- `--help`: 显示帮助信息
- `--obsidian-vault <路径>`: 指定Obsidian Vault路径（默认使用iCloud中的库）

### 使用示例

**示例1: 同步Claude对话历史**
```bash
/obsidian-sync --claude
```

**示例2: 同步特定沟通文件**
```bash
/obsidian-sync --file ~/Downloads/长尾内容.md
```

**示例3: 批量同步Downloads目录**
```bash
/obsidian-sync --downloads
```

**示例4: 指定Obsidian Vault路径**
```bash
/obsidian-sync --claude --obsidian-vault ~/Documents/Obsidian\ Vault/
```

## 支持的沟通内容类型

### 1. Claude对话历史
- **来源**: `~/.claude/history.jsonl`
- **处理脚本**: `~/.claude/scripts/claude_to_obsidian.py`
- **输出格式**: 按会话分组的结构化笔记，包含元数据、对话记录和主题标签

### 2. 金融客服沟通指南
- **示例文件**: `~/Downloads/长尾内容.md`
- **处理方式**: 清理格式，添加YAML元数据，创建专题笔记
- **标签系统**: `#沟通` `#客服` `#话术` `#金融`

### 3. 市场分析文档
- **示例文件**: `~/个人资料/AI采集项目/自动话脚本的制作/`目录下的分析文档
- **处理方式**: 合并相关文档，添加分析框架结构
- **标签系统**: `#A股` `#熊市` `#市场分析` `#投资`

### 4. 其他Markdown沟通文档
- **识别标准**: 包含"沟通"、"对话"、"客服"、"话术"、"客户"等关键词的Markdown文件
- **自动分类**: 基于内容分析自动分配标签

## 技术实现

### 核心脚本
本技能依赖于以下脚本：

1. **`claude_to_obsidian.py`** (已存在)
   - 位置: `~/.claude/scripts/claude_to_obsidian.py`
   - 功能: 将Claude对话历史转换为Obsidian笔记
   - 特性: 按会话分组、主题分析、索引生成

2. **`sync_communication.py`** (需创建)
   - 功能: 通用沟通文件同步脚本
   - 支持: 文件格式清理、元数据添加、标签分配

### 默认Obsidian Vault路径
- **主库**: `/Users/admin/Library/Mobile Documents/com~apple~CloudDocs/Documents/Obsidian Vault/`
- **备选库**: `/Users/admin/Documents/Obsidian Vault/`

### 文件命名规范
1. **Claude对话**: `Claude会话_YYYYMMDD_会话ID前8位.md`
2. **客服沟通**: `[主题] - 沟通指南.md`
3. **市场分析**: `[主题]分析.md`
4. **通用沟通**: `沟通记录_YYYYMMDD_主题.md`

## 同步流程

### 步骤1: 内容识别
1. 根据选项确定同步内容类型
2. 扫描指定位置查找相关文件
3. 分析文件内容和结构

### 步骤2: 内容处理
1. **格式清理**:
   - 移除HTML标签和特殊格式
   - 统一标题层级
   - 修复编码问题

2. **元数据添加**:
   ```yaml
   ---
   tags: [标签1, 标签2]
   created: YYYY-MM-DD
   updated: YYYY-MM-DD
   source: 原始文件路径
   type: 内容类型
   ---
   ```

3. **内容优化**:
   - 添加Obsidian双向链接
   - 创建相关笔记引用
   - 优化可读性

### 步骤3: 同步执行
1. 确定目标Obsidian Vault
2. 创建/更新笔记文件
3. 更新索引文件
4. 记录同步日志

### 步骤4: 结果验证
1. 检查生成的文件
2. 验证格式正确性
3. 提供同步报告

## 实际案例

### 案例1: 同步"长尾内容.md"
**原始文件**: `/Users/admin/Downloads/长尾内容.md`
**同步后文件**: `长尾运营策略 - 金融客服沟通指南.md`
**包含内容**:
- 完整的金融客服沟通指南
- 客户分类策略
- 重连话术模板
- 精准拉回方法
- 持续跟踪流程

**生成的元数据**:
```yaml
---
tags: [沟通, 客服, 话术, 金融]
created: 2026-02-28
updated: 2026-02-28
source: /Users/admin/Downloads/长尾内容.md
type: 客服沟通指南
---
```

### 案例2: 同步A股分析文档
**原始文件**:
1. `# 当前A股熊市阶段分析.md`
2. `### 熊市现在走到哪个阶段了？-鸟.md`

**同步后文件**: `A股熊市阶段分析.md`
**包含内容**:
- 市场现状分析
- 20年熊市回顾
- 熊市结束条件
- 当前评估建议

### 案例3: Claude对话同步
**输入**: `~/.claude/history.jsonl`
**输出**:
- `Claude会话_20260228_abc123de.md` (单个会话)
- `Claude对话索引.md` (总索引)
- `Claude项目索引.md` (项目索引)

## 索引系统

### 沟通内容索引
自动生成的`沟通内容索引.md`包含:
1. 所有同步内容的概览
2. 按类型分类的文件列表
3. 原始文件位置记录
4. 同步时间戳

### 标签索引系统
使用Obsidian标签系统实现:
- `#沟通`: 所有沟通相关笔记
- `#客服`: 客户服务相关
- `#话术`: 对话模板和脚本
- `#金融`: 金融行业相关
- `#A股`: A股市场分析
- `#市场分析`: 市场研究

## 配置选项

### 环境变量
```bash
export OBSIDIAN_VAULT_PATH="/path/to/your/vault"
export OBSIDIAN_SYNC_AUTO=true  # 自动同步新对话
export OBSIDIAN_TAG_PREFIX="沟通"
```

### 配置文件
`~/.claude/obsidian_sync_config.json`
```json
{
  "vault_path": "/Users/admin/Library/Mobile Documents/com~apple~CloudDocs/Documents/Obsidian Vault/",
  "backup_vault_path": "/Users/admin/Documents/Obsidian Vault/",
  "scan_paths": [
    "~/Downloads",
    "~/Desktop",
    "~/Documents"
  ],
  "file_patterns": [
    "*.md",
    "*.txt",
    "沟通*.docx"
  ],
  "keywords": ["沟通", "对话", "客服", "话术", "客户"],
  "auto_sync": false,
  "backup_original": true,
  "log_level": "info"
}
```

## 故障排除

### 常见问题

**问题1: 找不到Obsidian Vault**
```
解决方案:
1. 检查路径是否正确: /Users/admin/Library/Mobile Documents/com~apple~CloudDocs/Documents/Obsidian Vault/
2. 使用--obsidian-vault参数指定路径
3. 确认iCloud同步已开启
```

**问题2: 权限不足**
```
解决方案:
1. 检查文件读写权限
2. 确保在正确的用户下运行
3. 对于iCloud目录，可能需要手动授权
```

**问题3: 格式清理问题**
```
解决方案:
1. 手动清理原始文件格式
2. 使用--dry-run查看处理结果
3. 调整清理规则
```

### 调试模式
```bash
/obsidian-sync --claude --verbose
/obsidian-sync --file test.md --dry-run
```

## 扩展功能

### 1. 自动监控
- 监控指定目录的新文件
- 自动触发同步
- 发送通知提醒

### 2. 内容分析
- 自动提取关键词
- 生成内容摘要
- 智能分配标签

### 3. 版本管理
- 保留同步历史
- 支持回滚操作
- 差异对比

### 4. 多格式支持
- Markdown (.md)
- 文本文件 (.txt)
- Word文档 (.docx)
- PDF文件 (.pdf)

## 最佳实践

### 文件组织建议
```
Obsidian Vault/
├── 沟通内容/
│   ├── Claude对话/          # Claude历史记录
│   ├── 客服沟通/           # 客服话术模板
│   ├── 市场分析/           # 分析报告
│   └── 会议记录/           # 会议纪要
├── 索引/
│   ├── 沟通内容索引.md
│   ├── 标签索引.md
│   └── 时间线索引.md
└── 模板/
    ├── 沟通记录模板.md
    └── 分析报告模板.md
```

### 标签使用建议
1. **层级标签**: `#沟通/客服` `#沟通/会议`
2. **状态标签**: `#待处理` `#已完成` `#重要`
3. **项目标签**: `#项目/A股分析` `#项目/客户服务`

### 链接策略
1. **内部链接**: 使用`[[笔记名称]]`链接相关笔记
2. **外部引用**: 添加原始文件路径作为引用
3. **索引连接**: 确保所有笔记都能从索引访问

## 更新和维护

### 定期同步建议
```bash
# 每日同步Claude对话
0 22 * * * /obsidian-sync --claude

# 每周扫描Downloads目录
0 9 * * 1 /obsidian-sync --downloads
```

### 数据备份
1. 原始文件保持不动
2. 同步日志记录在`~/.claude/logs/obsidian_sync.log`
3. 配置定期备份同步结果

## 相关技能
- `/solution-finder`: 解决方案发现工具
- `/research`: 内容研究工具
- `/documentation`: 文档生成工具

## 执行步骤（Claude实际执行流程）

当用户调用`/obsidian-sync`时，Claude应执行以下步骤：

### 步骤1: 参数解析
1. 解析用户提供的选项和参数
2. 确定要同步的内容类型
3. 检查必要的依赖和权限

### 步骤2: 内容收集
**选项`--claude`**:
1. 检查`~/.claude/history.jsonl`文件是否存在
2. 运行`claude_to_obsidian.py`脚本
3. 指定输出目录为Obsidian Vault

**选项`--file`**:
1. 验证文件存在且有读取权限
2. 分析文件内容类型
3. 确定处理策略

**选项`--downloads`**:
1. 扫描Downloads目录
2. 识别沟通相关文件
3. 批量处理文件

### 步骤3: 内容处理
1. 根据文件类型选择合适的处理方式
2. 执行格式清理和优化
3. 添加Obsidian元数据和标签

### 步骤4: 同步执行
1. 确定目标Obsidian Vault路径
2. 创建必要的目录结构
3. 写入处理后的笔记文件
4. 更新索引文件

### 步骤5: 结果报告
1. 显示同步统计信息
2. 列出生成的文件
3. 提供查看和编辑建议
4. 记录同步日志

## 技能模板

### 沟通文件同步模板
```python
#!/usr/bin/env python3
"""
沟通文件同步到Obsidian的通用脚本
"""

import os
import sys
import re
from datetime import datetime
from pathlib import Path
import yaml

def sync_communication_file(source_path, vault_path):
    """同步单个沟通文件到Obsidian"""

    # 读取源文件
    with open(source_path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 分析内容类型
    content_type = analyze_content_type(content)

    # 生成目标文件名
    target_filename = generate_filename(source_path, content_type)
    target_path = os.path.join(vault_path, target_filename)

    # 处理内容
    processed_content = process_content(content, content_type, source_path)

    # 写入目标文件
    with open(target_path, 'w', encoding='utf-8') as f:
        f.write(processed_content)

    return target_path

def analyze_content_type(content):
    """分析内容类型"""
    content_lower = content.lower()

    if any(keyword in content_lower for keyword in ['客服', '话术', '客户']):
        return '客服沟通'
    elif any(keyword in content_lower for keyword in ['a股', '熊市', '市场']):
        return '市场分析'
    elif any(keyword in content_lower for keyword in ['会议', '讨论', '纪要']):
        return '会议记录'
    else:
        return '通用沟通'

def generate_filename(source_path, content_type):
    """生成目标文件名"""
    source_name = os.path.basename(source_path)
    date_str = datetime.now().strftime("%Y%m%d")

    # 清理源文件名
    clean_name = re.sub(r'[#\s]+', ' ', source_name)
    clean_name = clean_name.replace('.md', '').strip()

    if content_type == '客服沟通':
        return f"{clean_name} - 沟通指南.md"
    elif content_type == '市场分析':
        return f"{clean_name}分析.md"
    else:
        return f"沟通记录_{date_str}_{clean_name[:50]}.md"

def process_content(content, content_type, source_path):
    """处理内容，添加元数据等"""

    # 基础清理
    cleaned = clean_content(content)

    # 添加YAML元数据
    metadata = {
        'tags': get_tags(content_type),
        'created': datetime.now().strftime('%Y-%m-%d'),
        'updated': datetime.now().strftime('%Y-%m-%d'),
        'source': source_path,
        'type': content_type
    }

    # 构建最终内容
    yaml_content = yaml.dump(metadata, allow_unicode=True, default_flow_style=False)

    return f"---\n{yaml_content}---\n\n{cleaned}"

def clean_content(content):
    """清理内容格式"""
    # 移除HTML锚点
    cleaned = re.sub(r'<a[^>]*></a>', '', content)
    # 统一标题格式
    cleaned = re.sub(r'^#+\s+', '# ', cleaned, flags=re.MULTILINE)
    return cleaned

def get_tags(content_type):
    """根据内容类型获取标签"""
    tags_map = {
        '客服沟通': ['沟通', '客服', '话术', '金融'],
        '市场分析': ['A股', '市场分析', '投资', '金融'],
        '会议记录': ['沟通', '会议', '纪要'],
        '通用沟通': ['沟通', '文档']
    }
    return tags_map.get(content_type, ['沟通'])
```

## 注意事项
1. **文件权限**: 确保对Obsidian Vault有写入权限
2. **格式兼容**: 部分特殊格式可能需要手动调整
3. **备份原始**: 始终保留原始文件，同步过程不可逆
4. **定期维护**: 建议定期清理和优化同步的笔记

## 未来发展
1. **AI内容摘要**: 自动生成沟通内容摘要
2. **智能分类**: 基于机器学习的内容分类
3. **实时同步**: 监控并实时同步新内容
4. **跨平台支持**: 支持Windows、Linux系统

---
*最后更新: 2026-02-28*
*作者: Claude Code*
*版本: 1.0*