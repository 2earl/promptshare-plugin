#!/bin/sh
# Builds the package for OpenAI's plugin portal (ChatGPT and Codex): the Agent Plugins manifest,
# its MCP config and the icons. Usage: scripts/build-openai-zip.sh → dist/promptshare-<version>.zip
set -eu
cd "$(dirname "$0")/.."
version=$(python3 -c 'import json; print(json.load(open("plugin.json"))["version"])')
mkdir -p dist
out="dist/promptshare-$version.zip"
rm -f "$out"
zip -q -X "$out" plugin.json mcp.json LICENSE assets/icon.png assets/logo.png
echo "$out"
