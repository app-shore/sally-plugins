#!/usr/bin/env bash
#
# Build the ZIP that is uploaded to OpenAI's plugin portal (platform.openai.com/plugins).
# It is plugins/sally-chatgpt/ (manifest, MCP settings, icon) plus the skills from the Claude
# plugin, so both assistants are taught the same way.
#
# Usage: plugins/build-chatgpt-zip.sh   → plugins/dist/sally-chatgpt.zip
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
OUT="$HERE/dist"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

cp -R "$HERE/sally-chatgpt/." "$STAGE/"
cp -R "$HERE/sally/skills" "$STAGE/skills"

# OpenAI asks that skills do not name another assistant.
if grep -rniE "claude|anthropic" "$STAGE/skills" "$STAGE/plugin.json" "$STAGE/mcp.json"; then
  echo "Remove the assistant names above before building." >&2
  exit 1
fi

node -e '
const m = require(process.argv[1] + "/plugin.json").extensions["com.openai"];
const i = m.interface, t = m.review.test_cases;
const fail = (why) => { console.error(why); process.exit(1); };
if (i.displayName.length > 30) fail("displayName is over 30 characters");
if (i.shortDescription.length > 30) fail("shortDescription is over 30 characters");
if (i.longDescription.length > 4000) fail("longDescription is over 4000 characters");
if (i.defaultPrompt.length > 3 || i.defaultPrompt.some((p) => p.length > 128)) fail("defaultPrompt: at most 3, 128 characters each");
if (t.positive.length !== 5 || t.negative.length !== 3) fail("review needs exactly 5 positive and 3 negative test cases");
' "$STAGE"

mkdir -p "$OUT"
rm -f "$OUT/sally-chatgpt.zip"
(cd "$STAGE" && zip -qr "$OUT/sally-chatgpt.zip" .)
echo "Built $OUT/sally-chatgpt.zip"
