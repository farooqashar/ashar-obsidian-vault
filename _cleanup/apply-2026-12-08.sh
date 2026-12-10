#!/usr/bin/env bash
# Vault cleanup — 2026-12-08
# Files 15 loose notes, renames them, adds topical tags.
# Idempotent: re-running is a no-op. Never deletes. mv -n everywhere.
# RETIRE_DUPES=1 additionally retires byte-identical duplicate copies to ~/.Trash.
set -uo pipefail

VAULT="${VAULT:-$HOME/Desktop/Projects/ashar-mac}"
C="$VAULT/Clippings"
TS="$(date +%Y%m%d-%H%M%S)"

[ -d "$C" ] || { echo "FATAL: no Clippings dir at $C"; exit 1; }

moved=0; already=0; mvskip=0; tagged=0; tagskip=0; tagfail=0

# --- count dash-lines inside the tags: block only (opening --- delimiter skipped) ---
count_tags() {
  awk '
    /^tags:/ { inb=1; next }
    inb && /^[[:space:]]*-[[:space:]]/ { n++; next }
    inb { inb=0 }
    END { print n+0 }
  ' "$1"
}

add_tags() {
  local f="$1" t1="$2" t3="$3" n tmp lastbyte
  n="$(count_tags "$f")"
  if [ "$n" -gt 1 ]; then
    echo "  TAG SKIP (already has $n tags): $(basename "$f")"; tagskip=$((tagskip+1)); return 0
  fi
  if ! grep -q '^  - "clippings"$' "$f"; then
    echo "  TAG FAIL (no clippings anchor): $(basename "$f")"; tagfail=$((tagfail+1)); return 0
  fi
  for t in "$t1" "$t3"; do
    [ -z "$t" ] && continue
    if grep -q "^  - \"$t\"\$" "$f"; then
      echo "  TAG SKIP (has $t): $(basename "$f")"; tagskip=$((tagskip+1)); return 0
    fi
  done
  tmp="$(mktemp)" || { tagfail=$((tagfail+1)); return 0; }
  # 1 if the file ends with a newline, 0 if the clipper left it off
  endnl="$(tail -c 1 "$f" | wc -l | tr -d ' ')"
  awk -v a="$t1" -v b="$t3" '
    { print }
    /^  - "clippings"$/ && !ins { if (a != "") print "  - \"" a "\""; if (b != "") print "  - \"" b "\""; ins=1 }
  ' "$f" > "$tmp" || { rm -f "$tmp"; tagfail=$((tagfail+1)); return 0; }
  # preserve the clipper's missing EOF newline
  if [ "$endnl" = "0" ] && [ "$(tail -c 1 "$tmp" | wc -l | tr -d ' ')" = "1" ]; then
    truncate -s -1 "$tmp"
  fi
  if [ ! -s "$tmp" ]; then echo "  TAG FAIL (empty result): $(basename "$f")"; rm -f "$tmp"; tagfail=$((tagfail+1)); return 0; fi
  cat "$tmp" > "$f" && rm -f "$tmp"
  echo "  TAGGED ($t1${t3:+, $t3}): $(basename "$f")"
  tagged=$((tagged+1))
}

echo "=== filing loose notes ==="
while IFS='|' read -r src folder dest t1 t2; do
  [ -z "${src:-}" ] && continue
  S="$C/$src"
  D="$C/$folder/$dest"
  if [ -f "$S" ]; then
    if [ -e "$D" ]; then
      echo "SKIP (destination exists): $src -> $folder/$dest"; mvskip=$((mvskip+1))
    else
      mkdir -p "$C/$folder"
      if mv -n "$S" "$D" && [ -f "$D" ] && [ ! -f "$S" ]; then
        echo "OK moved: $src -> $folder/$dest"; moved=$((moved+1))
        add_tags "$D" "$t1" "$t2"
      else
        echo "SKIP (mv did not complete): $src"; mvskip=$((mvskip+1))
      fi
    fi
  elif [ -f "$D" ]; then
    echo "already filed: $folder/$dest"; already=$((already+1))
    add_tags "$D" "$t1" "$t2"
  else
    echo "SKIP (source missing, destination missing): $src"; mvskip=$((mvskip+1))
  fi
done <<'EOF'
AI companies are deciding our future..md|Reading|AI companies are deciding our future.md|essays|llm-providers
AI-native fund operations.md|Companies-Products|Hanover Park - AI-native fund operations.md|saas-products|
Ansible Community  Ansible documentation.md|Infra-DevOps|Ansible Community - Ansible documentation.md|devops-practice|
Expo Agentic Mobile Infrastructure for building application software.md|Infra-DevOps|Expo - Agentic Mobile Infrastructure.md|web-frameworks|devops-practice
JamesZhaoYsantai-account-center Local Santai account center semi-automated signup, quota tracking, sticky sessions, and a single-process 2API gateway..md|AI-Agents|santai-account-center - Local Santai account center (GitHub).md|agent-infra|llm-providers
MailDesk - Free download and install on Windows.md|Companies-Products|MailDesk - Free download and install on Windows.md|saas-products|
The Foundation for your Design System.md|Infra-DevOps|shadcn - The Foundation for your Design System.md|web-frameworks|
The Sandbox Kernel for Agents.md|Infra-DevOps|gVisor - The Sandbox Kernel for Agents.md|containers|agent-infra
The Top DevTech Startups in YC F26.md|Reading|The Top DevTech Startups in YC F26.md|essays|startups
The app people use to manage AI agents for work.md|AI-Agents|Paperclip - The app people use to manage AI agents for work.md|agent-infra|saas-products
The cloud for AI agents.md|AI-Agents|Maritime - The cloud for AI agents.md|agent-infra|containers
Weave Code Max  First month free.md|AI-Agents|Weave Code Max - First month free.md|llm-providers|coding-agents
Weave Router Open-Source LLM Router for Coding Agents.md|AI-Agents|Weave Router - Open-Source LLM Router for Coding Agents.md|llm-providers|coding-agents
boat Cheapest, Most Powerful Sandboxes for Agents.md|AI-Agents|boat - Cheapest, Most Powerful Sandboxes for Agents.md|agent-infra|containers
boat Cheapest, Most Powerful Sandboxes for Agents 1.md|AI-Agents|boat - Cheapest, Most Powerful Sandboxes for Agents 1.md|agent-infra|containers
EOF

echo
echo "summary: moved $moved, already filed $already, mv skipped $mvskip, tagged $tagged, tag skipped $tagskip, tag failed $tagfail"

# ---------------------------------------------------------------------------
# Optional: retire byte-identical duplicate copies to ~/.Trash.
# The list is built by this scan at run time, never from a report.
# ---------------------------------------------------------------------------
if [ "${RETIRE_DUPES:-0}" = "1" ]; then
  echo
  echo "=== retiring byte-identical duplicates to ~/.Trash ==="
  mkdir -p "$HOME/.Trash"
  retired=0; rskip=0
  while IFS= read -r dup; do
    rel="${dup#"$VAULT"/}"
    base="$(basename "$dup")"
    orig_base="$(echo "$base" | sed -E 's/ [0-9]+\.md$/.md/')"
    orig="$(dirname "$dup")/$orig_base"
    [ -f "$orig" ] || { echo "SKIP (no sibling): $rel"; rskip=$((rskip+1)); continue; }
    h1="$(shasum -a 256 "$dup"  | awk '{print $1}')"
    h2="$(shasum -a 256 "$orig" | awk '{print $1}')"
    if [ "$h1" != "$h2" ]; then
      echo "SKIP (not identical any more): $rel"; rskip=$((rskip+1)); continue
    fi
    flat="${rel//\//__}"
    target="$HOME/.Trash/${TS}__${flat}"
    if [ -e "$target" ]; then echo "SKIP (trash target exists): $rel"; rskip=$((rskip+1)); continue; fi
    if mv -n "$dup" "$target" && [ -f "$target" ] && [ ! -f "$dup" ]; then
      echo "RETIRED: $rel -> ~/.Trash/${TS}__${flat}"; retired=$((retired+1))
    else
      echo "SKIP (mv did not complete): $rel"; rskip=$((rskip+1))
    fi
  done < <(find "$C" -name '* [0-9].md' -type f | sort)
  echo "retire summary: retired $retired, skipped $rskip"
fi
