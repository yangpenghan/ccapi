#!/usr/bin/env bash
# ccapi 安装脚本
set -euo pipefail

BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
CONFIG_DIR="$HOME/.config/ccapi"
CONFIG="$CONFIG_DIR/config"
SRC="$(cd "$(dirname "$0")" && pwd)"

echo "→ 安装 ccapi 到 $BIN_DIR"
mkdir -p "$BIN_DIR"
cp "$SRC/ccapi" "$BIN_DIR/ccapi"
chmod +x "$BIN_DIR/ccapi"

if [ ! -f "$CONFIG" ]; then
  mkdir -p "$CONFIG_DIR"
  cp "$SRC/config.example" "$CONFIG"
  chmod 600 "$CONFIG"
  echo "→ 已创建配置模板: $CONFIG"
  echo "  请编辑它,填入你的网关 base_url / token / 模型清单。"
else
  echo "→ 配置已存在,跳过: $CONFIG"
fi

case ":$PATH:" in
  *":$BIN_DIR:"*) : ;;
  *) echo "⚠️  $BIN_DIR 不在 PATH 中,请把它加进 ~/.bashrc:"
     echo "    export PATH=\"$BIN_DIR:\$PATH\"" ;;
esac

command -v jq >/dev/null || echo "⚠️  未检测到 jq,请安装: apt install jq / brew install jq"

echo "✅ 完成。运行 'ccapi' 查看状态。"
