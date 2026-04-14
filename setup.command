#!/bin/bash
# 一键设置脚本 - 在其他电脑运行

SYNC_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== AI 工具配置一键设置 ==="

# 创建目录
mkdir -p ~/.claude/skills
mkdir -p ~/.opencode/skills

# 创建符号链接
echo "链接 Claude Code 技能..."
ln -sf "$SYNC_DIR/claude-skills" ~/.claude/skills

echo "链接 OpenCode 技能..."
ln -sf "$SYNC_DIR/opencode-skills" ~/.opencode/skills

echo "链接 Caveman..."
ln -sf "$SYNC_DIR/caveman" ~/.caveman

echo "链接 Hermes Agent..."
ln -sf "$SYNC_DIR/hermes-agent" ~/.hermes-agent

echo "链接 OpenCode 配置..."
ln -sf "$SYNC_DIR/opencode-config" ~/.opencode

echo ""
echo "=========================================="
echo "  ✓ 设置完成！"
echo "=========================================="
echo ""
echo "请重启 Claude Code / OpenCode"
echo ""
echo "技能列表:"
ls ~/.claude/skills/ 2>/dev/null | head -10
