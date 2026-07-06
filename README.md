# My Skills

个人 Claude Code Commands 集中管理仓库。

## 目录结构

```
commands/        # slash command 文件（.md）
install.sh       # 安装脚本，复制到 ~/.claude/commands/
```

## 安装

```bash
./install.sh
```

脚本会将 `commands/` 下的文件复制到 `~/.claude/commands/`。

## 已有 Commands

| Command | 说明 |
|---------|------|
| usage-check | 检查模型用量是否与计费周期时间进度匹配 |

## 添加新 Command

1. 在 `commands/` 下创建 `.md` 文件
2. 运行 `./install.sh` 安装
