# ccapi

在多个 API 网关之间一键切换 [Claude Code](https://claude.com/claude-code) 的默认模型与端点。

Claude Code 全局只认一份 `~/.claude/settings.json`,一次只能配一个 `ANTHROPIC_BASE_URL`。
当你同时有多个 Anthropic 兼容网关(自建 New API 中转、智谱官方、其他第三方…),
想在它们之间随时切换、并顺手指定默认模型时,手动改配置文件既繁琐又容易出错。

`ccapi` 用一个命令解决:切网关、设默认模型、校验模型白名单,并自动备份配置。
终端和 VS Code 扩展都适用(两者都读同一份 `settings.json`)。

## 特性

- **一键切网关**:`ccapi glm` / `ccapi newapi`
- **顺手指定默认模型**:`ccapi newapi claude-sonnet-5`
- **仪表盘**:直接 `ccapi` 查看当前网关、默认模型、各网关可选模型清单
- **模型白名单校验**:切到网关不存在的模型会被拦下并提示可选项(避免"配了但不可用")
- **配置与代码分离**:token 存在 `~/.config/ccapi/config`(权限 600),脚本可安全发布
- **自动备份**:每次改动前备份到 `settings.json.bak`
- 纯 bash + jq,无其他依赖

## 安装

```bash
git clone <this-repo> ccapi && cd ccapi
./install.sh
```

安装脚本会:把 `ccapi` 拷到 `~/.local/bin/`;若无配置则从 `config.example` 生成 `~/.config/ccapi/config`。
然后编辑该配置填入你的网关信息。需要 `jq`。

## 配置

`~/.config/ccapi/config`,每行一个网关,`|` 分隔:

```
name | base_url | token | default_model | model1 model2 ...
```

- **base_url** 不要带 `/v1` —— Claude Code 会自动拼 `/v1/messages`。
  例如自建 New API 填 `https://your-host.com`,智谱官方填 `https://open.bigmodel.cn/api/anthropic`。
- **models** 是空格分隔的白名单,切换时会校验。

见 [`config.example`](config.example)。

## 用法

```bash
ccapi                      # 仪表盘:当前状态 + 各网关可选模型
ccapi status               # 单行状态
ccapi list                 # 列出已配置网关
ccapi glm                  # 切到 glm 网关(用其默认模型)
ccapi newapi claude-sonnet-5   # 切到 newapi 并把默认模型设为 claude-sonnet-5
```

改完后需让 Claude Code 重新读配置才生效:
- **终端**:重开 `claude`
- **VS Code 扩展**:重启 Claude 会话(命令面板 → Reload,或新开会话)

## 环境变量

- `CCAPI_CONFIG` —— 覆盖配置文件路径(默认 `~/.config/ccapi/config`)
- `CLAUDE_SETTINGS` —— 覆盖 Claude 配置路径(默认 `~/.claude/settings.json`)

## 恢复

每次切换会备份到 `~/.claude/settings.json.bak`,改错可恢复:

```bash
cp ~/.claude/settings.json.bak ~/.claude/settings.json
```

## 说明:终端也可用别名做临时切换

若只在终端用、且不想改全局配置文件,可用 shell 别名靠环境变量临时覆盖(仅该次会话有效):

```bash
alias cc-glm='ANTHROPIC_BASE_URL="https://open.bigmodel.cn/api/anthropic" ANTHROPIC_AUTH_TOKEN="<token>" claude --model glm-5.2'
```

但 VS Code 扩展不继承此类环境变量,只能用 `ccapi` 改配置文件。

## License

MIT
