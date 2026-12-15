#!/usr/bin/env bash
set -euo pipefail
root=$PWD
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
npm pack --pack-destination "$dir"
GOBIN="$dir" GOWORK=off go install github.com/hev/kit/cmd/hev@v0.8.1-0.20261214221425-d44c8f5a98bf
cd "$dir"
printf '{"private":true,"type":"module"}\n' > package.json
npm install --ignore-scripts --no-audit --no-fund ./*.tgz
cp "$root/test/types.ts" .
"$root/node_modules/.bin/tsc" --strict --noEmit --module nodenext --target es2022 types.ts
mkdir -p .config/hev
printf 'cap=1\n[hosts.local]\nlocal=true\n' > .config/hev/dispatch.toml
# shellcheck disable=SC2016 # Match literal Markdown fences.
sed -n '/^```ts$/,/^```$/p' "$root/README.md" | sed '/^```/d' > example.mjs
for runtime in node bun; do
  env -i PATH="$dir:$PATH" HOME="$dir" TMUX_TMPDIR="$dir" "$runtime" example.mjs
done
