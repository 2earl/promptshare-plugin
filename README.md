# Prompt Share for AI assistants

[Prompt Share](https://promptshare.cc) keeps the prompts you reuse and the notes you want to keep
(shared sessions: a brief, decisions, questions, tasks), so you can use them from any assistant
and share them with people you choose. This repository packages its MCP server,
`https://mcp.2earl.com/promptshare`, for each assistant's plugin or extension format.

You need a free 2earl account: the first use opens login.2earl.com, where you sign in with Google
and choose what the assistant may do. Docs, examples and the full tool list:
https://promptshare.cc/connect

## Install

| Assistant | How |
|---|---|
| **Claude** (claude.ai, desktop, mobile) | Settings → Connectors → Add custom connector → `https://mcp.2earl.com/promptshare` |
| **Claude Code** | `/plugin marketplace add 2earl/promptshare-plugin`, then `/plugin install promptshare@2earl` |
| **ChatGPT** | Settings → turn on developer mode → create an app with `https://mcp.2earl.com/promptshare`, OAuth |
| **Codex** | `codex plugin marketplace add 2earl/promptshare-plugin`, or `codex mcp add promptshare --url https://mcp.2earl.com/promptshare` and `codex mcp login promptshare` |
| **Gemini CLI** | `gemini extensions install https://github.com/2earl/promptshare-plugin` |
| **Gemini** (gemini.google.com) | Settings → Connected Apps → Add a custom app → `https://mcp.2earl.com/promptshare` |
| **Antigravity** | `agy plugin install https://github.com/2earl/promptshare-plugin`, or add [`antigravity/mcp_config.json`](antigravity/mcp_config.json)'s entry to your `mcp_config.json`, then **Authenticate** |
| **Any other MCP client** | Streamable HTTP at `https://mcp.2earl.com/promptshare`, OAuth 2.1 with discovery (RFC 9728), DCR or CIMD |

## What's here

| File | For |
|---|---|
| `gemini-extension.json`, `GEMINI.md` | Gemini CLI extension (and the gallery at geminicli.com/extensions) |
| `.claude-plugin/plugin.json`, `.mcp.json` | Claude Code plugin |
| `.claude-plugin/marketplace.json` | Claude Code marketplace `2earl` |
| `plugin.json`, `mcp.json`, `assets/` | OpenAI plugin (ChatGPT and Codex), Agent Plugins format |
| `.agents/plugins/marketplace.json` | Codex marketplace `2earl` |
| `.antigravity-plugin/plugin.json`, `mcp_config.json`, `assets/antigravity-logo.png` | Antigravity plugin (and its Marketplace) |
| `antigravity/mcp_config.json` | Antigravity, by hand |
| `scripts/build-openai-zip.sh` | The ZIP for OpenAI's plugin portal |

## Privacy and terms

Prompt Share stores only what you or your assistant explicitly save; it never reads your chat
history and keeps no profile of you. [Privacy policy](https://2earl.com/privacy) ·
[Terms](https://2earl.com/terms) · Support: promptshare@2earl.com

The files in this repository are under the MIT licence; the Prompt Share service is 2earl's.
