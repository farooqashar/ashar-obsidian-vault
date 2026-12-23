#!/usr/bin/env bash
# Vault cleanup — 2026-12-22
# Files 26 loose notes, cleans filenames, adds topical tags.
# Optional: RETIRE_DUPES=1 retires byte-identical duplicates to ~/.Trash.
# Never deletes. mv -n everywhere. Re-running is a no-op.
set -uo pipefail

VAULT="${VAULT:-$HOME/Desktop/Projects/ashar-mac}"
C="$VAULT/Clippings"
[ -d "$C" ] || { echo "FATAL: no Clippings at $C"; exit 1; }

moved=0; already=0; skipped=0; tagged=0; tagskip=0; tagfail=0

# from|folder|to|tag1|tag2
FILES=$(cat <<'DATA'
A new kind of cyberattack is targeting coding agents.md|AI-Agents|A new kind of cyberattack is targeting coding agents.md|coding-agents|privacy
Derek Sivers.md|Misc|Derek Sivers.md|personal-sites|essays
Docker Sandboxes Now Come with Built-in Inference.md|Infra-DevOps|Docker Sandboxes Now Come with Built-in Inference.md|containers|agent-infra
Evidence from scaling agents at Anthropic.md|Reading|Evidence from scaling agents at Anthropic.md|essays|agent-infra
From Response to Resilience.md|Companies-Products|Surefire Cyber - From Response to Resilience.md|saas-products|privacy
Get Ready for Banks to Collapse, Says Godfather of AI.md|Reading|Get Ready for Banks to Collapse, Says Godfather of AI.md|essays|privacy
Higgsfield AI — AI-native creative suite.md|Companies-Products|Higgsfield AI - AI-native creative suite.md|saas-products|
Higgsfield AI — AI-native creative suite 1.md|Companies-Products|Higgsfield AI - AI-native creative suite 1.md|saas-products|
Home.md|Companies-Products|Base10 - Investing in Automation for the Real Economy.md|startups|
Honcho open-source AI memory for agents.md|AI-Agents|Honcho - open-source AI memory for agents.md|agent-infra|saas-products
How the World Vibe Coded 2026.md|Reading|How the World Vibe Coded 2026 (Emergent).md|essays|coding-agents
How the World Vibe Coded 2026 1.md|Reading|How the World Vibe Coded 2026 (Emergent) 1.md|essays|coding-agents
I Enrolled an A.I. Agent in College. It Just Graduated..md|Reading|I Enrolled an A.I. Agent in College. It Just Graduated.md|essays|
Ivy by FLORA - Your Creative Assistant.md|Companies-Products|Ivy by FLORA - Your Creative Assistant.md|saas-products|
MTA Rewind 2026.md|NYC-Local|MTA Rewind 2026.md|nyc|fun
Ride a bike through New York.md|NYC-Local|Ride a bike through New York.md|nyc|fun
Rovi Health Clinical intelligence for employer health plans.md|Companies-Products|Rovi Health - Clinical intelligence for employer health plans.md|startups|saas-products
Seon Woo (Sunny) Lee 이선우 · Thoughtful software, down to the details.md|Misc|Seon Woo (Sunny) Lee 이선우 · Thoughtful software, down to the details.md|personal-sites|
Test, transform and automate Web requests and emails.md|Infra-DevOps|Webhook.site - Test, transform and automate Web requests.md|devops-practice|networking
Vibecode AI App Builder Launch iPhone & Web Apps.md|Companies-Products|Vibecode - AI App Builder.md|saas-products|coding-agents
Welcome.md|Fun-Curiosities|FMHY - The largest collection of free stuff on the internet.md|fun|
What Is Dropshipping and How Does It Work? (2027).md|Misc|What Is Dropshipping and How Does It Work (2027).md|startups|
Where humans and teammates come to work.md|AI-Agents|Oasis HQ - Where humans and teammates come to work.md|agent-infra|saas-products
Your Name.md|Fun-Curiosities|Your Name.md|fun|film
language version 0.1.77.md|Infra-DevOps|Kobo - AI-conscious programming language for .NET.md|devops-practice|
personal websites with a now page.md|Misc|nownownow - personal websites with a now page.md|personal-sites|
DATA
)

# ---- add_tags <file> <tag1> <tag2> -------------------------------------
# Counts dash-entries inside the tags: block ONLY, skipping the opening ---
# delimiter, and anchors insertion to the literal `  - "clippings"` line.
add_tags() {
  local f="$1" t1="${2:-}" t2="${3:-}"
  [ -n "$t1" ] || { tagskip=$((tagskip+1)); echo "  TAG SKIP (none planned): $(basename "$f")"; return; }
  [ -f "$f" ] || { tagfail=$((tagfail+1)); echo "  TAG FAIL (missing): $f"; return; }
  local existing
  existing=$(awk '
    BEGIN { infm=0; intags=0 }
    {
      if (NR==1 && $0=="---") { infm=1; next }          # skip opening delimiter
      if (infm && $0 ~ /^---[[:space:]]*$/) exit        # end of frontmatter
      if ($0 ~ /^tags:[[:space:]]*$/) { intags=1; next }
      if (intags) {
        if ($0 ~ /^[[:space:]]+-[[:space:]]/) {
          t = $0
          sub(/^[[:space:]]+-[[:space:]]*/, "", t)
          gsub(/^"|"$/, "", t)
          if (t != "clippings" && t != "") print t
          next
        } else { intags = 0 }
      }
    }
  ' "$f")
  if [ -n "$existing" ]; then
    tagskip=$((tagskip+1)); echo "  TAG SKIP (already topical): $(basename "$f")"; return
  fi
  grep -q '^  - "clippings"$' "$f" || { tagfail=$((tagfail+1)); echo "  TAG FAIL (no anchor): $(basename "$f")"; return; }
  local ins="  - \"$t1\""
  [ -n "$t2" ] && ins="$ins"$'\n'"  - \"$t2\""
  # preserve the file's original final-newline state: awk always emits one
  local had_nl=1
  [ -n "$(tail -c1 "$f")" ] && had_nl=0
  local tmp; tmp=$(mktemp)
  awk -v ins="$ins" 'BEGIN{done=0} {print} !done && $0=="  - \"clippings\"" {print ins; done=1}' "$f" > "$tmp" || { tagfail=$((tagfail+1)); rm -f "$tmp"; return; }
  if [ -s "$tmp" ]; then
    if [ "$had_nl" -eq 1 ]; then cat "$tmp" > "$f"; else printf '%s' "$(cat "$tmp")" > "$f"; fi
    tagged=$((tagged+1)); echo "  TAG OK: $(basename "$f") [$t1${t2:+, $t2}]"
  else
    tagfail=$((tagfail+1)); echo "  TAG FAIL (empty rewrite): $(basename "$f")"
  fi
  rm -f "$tmp"
}

echo "== Filing loose notes =="
while IFS='|' read -r from folder to t1 t2; do
  [ -n "${from:-}" ] || continue
  src="$C/$from"; dstdir="$C/$folder"; dst="$dstdir/$to"
  mkdir -p "$dstdir"
  if [ ! -e "$src" ]; then
    if [ -e "$dst" ]; then already=$((already+1)); echo "ALREADY: $folder/$to"; add_tags "$dst" "$t1" "$t2"
    else skipped=$((skipped+1)); echo "MISSING: $from (not loose, not at destination)"; fi
    continue
  fi
  if [ -e "$dst" ]; then
    skipped=$((skipped+1)); echo "SKIP (destination exists): $from -> $folder/$to"; continue
  fi
  mv -n "$src" "$dst"
  if [ -e "$dst" ] && [ ! -e "$src" ]; then
    moved=$((moved+1)); echo "OK: $from -> $folder/$to"; add_tags "$dst" "$t1" "$t2"
  else
    skipped=$((skipped+1)); echo "MV SILENTLY SKIPPED: $from -> $folder/$to"
  fi
done <<< "$FILES"

# ---- duplicate retirement (opt-in) -------------------------------------
if [ "${RETIRE_DUPES:-0}" = "1" ]; then
  echo
  echo "== Retiring byte-identical duplicates to ~/.Trash =="
  TRASH="$HOME/.Trash"; mkdir -p "$TRASH"
  stamp=$(date +%Y%m%d-%H%M%S); retired=0; left=0
  while IFS= read -r dup; do
    base="${dup% 1.md}.md"
    [ -f "$base" ] || { echo "  LEAVE (no base): ${dup#$C/}"; left=$((left+1)); continue; }
    h1=$(shasum -a 256 "$dup"  | awk '{print $1}')
    h2=$(shasum -a 256 "$base" | awk '{print $1}')
    if [ "$h1" = "$h2" ]; then
      rel="${dup#$C/}"; flat="${rel//\//__}"
      mv -n "$dup" "$TRASH/${stamp}__${flat}"
      if [ ! -e "$dup" ]; then echo "  RETIRED: $rel"; retired=$((retired+1))
      else echo "  LEAVE (mv skipped): $rel"; left=$((left+1)); fi
    else
      echo "  LEAVE (hash differs): ${dup#$C/}"; left=$((left+1))
    fi
  done < <(find "$C" -type f -name '* 1.md' | sort)
  echo "retired $retired, left $left"
fi

echo
echo "SUMMARY: moved $moved, already filed $already, mv skipped $skipped, tagged $tagged, tag skipped $tagskip, tag failed $tagfail"
loose=$(find "$C" -maxdepth 1 -type f -name '*.md' | wc -l | tr -d ' ')
echo "loose notes remaining in Clippings/: $loose"
