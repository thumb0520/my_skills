#!/bin/bash
# 将 commands/ 目录下的所有 .md 文件复制到 ~/.claude/commands/

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
COMMANDS_DIR="$SCRIPT_DIR/commands"
TARGET_DIR="$HOME/.claude/commands"

mkdir -p "$TARGET_DIR"

for cmd in "$COMMANDS_DIR"/*.md; do
    [ -f "$cmd" ] || continue
    name="$(basename "$cmd")"
    target="$TARGET_DIR/$name"

    if [ -L "$target" ]; then
        echo "  移除旧链接: $name"
        rm "$target"
    fi

    cp "$cmd" "$target"
    echo "  已安装: $name"
done

echo "✅ 完成"
