#!/usr/bin/env bash
# Stop hook of the `design` skill (frontmatter): the turn can't end while page files in the
# repo changed after the last AI-tells verdict (SKILL.md §6, references/ai-tells.md).
# Passes when: nothing UI changed against HEAD, the verdict (or "Waived: <reason>") file is newer
# than every changed file, or this session was already blocked 3 times.
# Only files touched after the skill was loaded count: `ai-tells-gate.sh start` (a once-only
# PreToolUse hook in the same frontmatter) stamps that moment, so old untracked mockups don't.
# ponytail: compares against HEAD only; UI committed mid-session escapes the gate.
set -uo pipefail
input=$(cat)
dir="${XDG_RUNTIME_DIR:-/tmp}/design-gate"; mkdir -p "$dir"
session=$(jq -r '.session_id // "unknown"' <<<"$input")
if [ "${1:-}" = start ]; then [ -f "$dir/$session.start" ] || touch "$dir/$session.start"; exit 0; fi
[ "$(jq -r '.stop_hook_active // false' <<<"$input")" = true ] && exit 0
cwd=$(jq -r '.cwd // "."' <<<"$input")
root=$(git -C "$cwd" rev-parse --show-toplevel 2>/dev/null) || exit 0

ui='\.(html?|css|scss|astro|tsx|jsx|vue|svelte|php|njk|liquid|hbs)$'
changed=$( { git -C "$root" diff --name-only HEAD; git -C "$root" ls-files -o --exclude-standard; } \
  2>/dev/null | grep -E "$ui" | grep -vE '(^|/)(dist|build|out|node_modules|docs/[^/]*/shots)/' )
[ -z "$changed" ] && exit 0

verdict="$dir/$session.md"; count="$dir/$session.count"

start=$(stat -c %Y "$dir/$session.start" 2>/dev/null || echo 0)
newest=0; mine=""
while IFS= read -r f; do
  t=$(stat -c %Y "$root/$f" 2>/dev/null || echo 0)
  [ "$t" -lt "$start" ] && continue
  mine+="$f"$'\n'; [ "$t" -gt "$newest" ] && newest=$t
done <<<"$changed"
changed=${mine%$'\n'}
[ -z "$changed" ] && exit 0
[ -f "$verdict" ] && [ "$(stat -c %Y "$verdict")" -ge "$newest" ] && exit 0

n=$(( $(cat "$count" 2>/dev/null || echo 0) + 1 )); echo "$n" >"$count"
[ "$n" -gt 3 ] && { echo "design gate: 3 rounds used, letting the turn end; say in the hand-over that the AI-tells check is not done." >&2; exit 0; }

cat >&2 <<EOF
design gate ($n/3): page files changed and no AI-tells verdict covers them:
$(head -5 <<<"$changed")
Before handing over, do design §6 "AI-tells check": screenshot the page, give the shots and
~/.claude/skills/design/references/ai-tells.md (nothing else) to a fresh subagent, fix or
justify each hit, then write its verdict and your fixes to:
  $verdict
If the page is not ready for that yet (you are asking the user something, or only planning),
write one line "Waived: <reason>" there instead.
EOF
exit 2
