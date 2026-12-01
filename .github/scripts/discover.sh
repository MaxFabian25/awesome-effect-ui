#!/usr/bin/env bash
# Lists repos that use Effect UI but aren't in README.md or reviewed.txt,
# and listed repos that are archived or idle. Prints Markdown.
set -euo pipefail
cd "$(dirname "$0")"

queries=(
  '"pkg.pr.new/Effect-TS/ui/@effect/ui" filename:package.json'
  '"pkg.pr.new/Effect-TS/ui/@effect/ui-kit" filename:package.json'
  '"pkg.pr.new/Effect-TS/ui/@effect/ui-native" filename:package.json'
  '"pkg.pr.new/Effect-TS/ui/@effect/ui-opentui" filename:package.json'
  '"pkg.pr.new/Effect-TS/ui/@effect/ui" filename:pnpm-workspace.yaml'
  '"from \"@effect/ui/html\""'
)

listed=$(grep -oE 'github\.com/[^/)]+/[^/)#]+' ../../README.md | cut -d/ -f2,3 | tr 'A-Z' 'a-z' | sort -u)
skip=$(printf '%s\n%s\n' "$listed" "$(tr 'A-Z' 'a-z' < reviewed.txt)" | sort -u)

search() {
  for attempt in 1 2 3 4 5; do
    gh search code "$1" --limit 100 --json repository --jq '.[].repository.nameWithOwner' && return
    sleep $((attempt * 20)) # code search is throttled hard in Actions
  done
  echo "Code search kept failing for: $1" >&2
  exit 1
}

raw=$(mktemp)
for q in "${queries[@]}"; do
  search "$q" >> "$raw"
  sleep 10
done
found=$(tr 'A-Z' 'a-z' < "$raw" | sort -u | grep -v '^effect-ts/' || true)

new=$(comm -23 <(echo "$found") <(echo "$skip") | sed '/^$/d')

echo "## Unreviewed repos using Effect UI"
echo
if [ -z "$new" ]; then echo "None."; else
  echo "| Repo | Stars | Created | Description |"
  echo "| --- | --: | --- | --- |"
  for r in $new; do
    gh repo view "$r" --json nameWithOwner,stargazerCount,createdAt,description,isFork \
      --jq 'select(.isFork | not) | "| [\(.nameWithOwner)](https://github.com/\(.nameWithOwner)) | \(.stargazerCount) | \(.createdAt[:10]) | \(.description // "" | gsub("\\|"; "/")) |"' || true
  done
fi
echo
echo "Add rejects to \`.github/scripts/reviewed.txt\` so they stop appearing."
echo
echo "## Listed repos that are archived or idle for 90 days"
echo
cutoff=$(date -u -d '90 days ago' +%Y-%m-%d 2>/dev/null || date -u -v-90d +%Y-%m-%d)
stale=$(for r in $(echo "$listed" | grep -vE '^(effect-ts|evancz)/'); do
  gh api "repos/$r" --jq "select(.archived or .pushed_at[:10] < \"$cutoff\") | \"- [\(.full_name)](\(.html_url)) archived: \(.archived), last push: \(.pushed_at[:10])\"" 2>/dev/null || echo "- $r: not found"
done)
echo "${stale:-None.}"
