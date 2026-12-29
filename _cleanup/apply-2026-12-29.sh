#!/bin/bash
# Vault cleanup — 2026-12-29
# Files this week's loose notes, cleans filenames, titles one untitled note, adds tags.
# Idempotent: re-running is a no-op. Never deletes. mv -n everywhere.
#
#   ./apply-2026-12-29.sh                 # file + rename + tag
#   RETIRE_DUPES=1 ./apply-2026-12-29.sh  # additionally move byte-identical dupes to ~/.Trash
#
# Run the RETIRE_DUPES pass on the Mac itself: ~/.Trash must be the real one.

set -uo pipefail

VAULT="$HOME/Desktop/Projects/ashar-mac"
[ -n "${VAULT_OVERRIDE:-}" ] && VAULT="$VAULT_OVERRIDE"
C="$VAULT/Clippings"

if [ ! -d "$C" ]; then echo "FATAL: $C not found"; exit 1; fi

moved=0; already=0; skipped=0; missing=0
tagged=0; tagskip=0; tagfail=0

sha() { shasum -a 256 "$1" 2>/dev/null | awk '{print $1}'; }

# Count topical tags (anything in the tags: block other than "clippings").
# The opening --- delimiter is skipped explicitly; $0 is never rewritten mid-scan.
topical_tag_count() {
  awk '
    BEGIN { inf=0; intags=0; n=0 }
    {
      if (NR==1 && $0=="---") { inf=1; next }
      if (inf==1 && $0=="---") { exit }
      if (inf==1) {
        if ($0 ~ /^tags:/) { intags=1; next }
        if (intags==1) {
          if ($0 ~ /^[ \t]+-[ \t]/) {
            v = $0
            sub(/^[ \t]+-[ \t]*/, "", v)
            gsub(/^"|"$/, "", v)
            if (v != "clippings") n++
          } else {
            intags = 0
          }
        }
      }
    }
    END { print n+0 }
  ' "$1"
}

# Insert tag lines immediately after the   - "clippings" entry, inside frontmatter only.
# Preserves the file's original final-newline state.
insert_tags() {
  f="$1"; shift
  tl="$*"
  if [ -n "$(tail -c 1 "$f" 2>/dev/null)" ]; then nonl=1; else nonl=0; fi
  # Temp file lives outside the vault: the vault mount can refuse unlink,
  # which would leave strays beside the notes (seen live on 2026-12-29).
  tmp=$(mktemp "${TMPDIR:-/tmp}/vaultcleanup.XXXXXX") || return 1
  awk -v tags="$tl" '
    BEGIN { n = split(tags, T, " "); inf=0; done=0 }
    {
      if (NR==1 && $0=="---") { inf=1; print; next }
      if (inf==1 && $0=="---") { inf=0; print; next }
      print
      if (inf==1 && done==0 && $0 ~ /^[ \t]+-[ \t]*"?clippings"?[ \t]*$/) {
        for (i=1; i<=n; i++) print "  - \"" T[i] "\""
        done=1
      }
    }
    END { exit (done==1 ? 0 : 3) }
  ' "$f" > "$tmp"
  rc=$?
  if [ $rc -ne 0 ]; then rm -f "$tmp"; return 1; fi
  if [ "$nonl" = "1" ]; then perl -0777 -i -pe 's/\n\z//' "$tmp"; fi
  cat "$tmp" > "$f"; rc=$?
  rm -f "$tmp" 2>/dev/null
  return $rc
}

apply_tags() {
  dst="$1"; shift
  tl="$*"
  [ -z "$tl" ] && return 0
  n=$(topical_tag_count "$dst")
  if [ "$n" -gt 0 ]; then
    echo "    TAGSKIP (already has $n topical tag(s))"; tagskip=$((tagskip+1)); return 0
  fi
  if insert_tags "$dst" $tl; then
    echo "    TAGGED  $tl"; tagged=$((tagged+1))
  else
    echo "    TAGFAIL (no clippings anchor)"; tagfail=$((tagfail+1))
  fi
}

# file_note <loose filename> <dest folder> <dest filename> <space-separated tags|"">
file_note() {
  src="$C/$1"; dstdir="$C/$2"; dst="$dstdir/$3"; tl="${4:-}"
  if [ ! -f "$src" ]; then
    if [ -f "$dst" ]; then
      echo "ALREADY $2/$3"; already=$((already+1)); apply_tags "$dst" $tl
    else
      echo "MISSING $1"; missing=$((missing+1))
    fi
    return 0
  fi
  mkdir -p "$dstdir"
  mv -n "$src" "$dst"
  if [ -f "$src" ]; then
    echo "SKIP    $1  (mv -n refused: $2/$3 exists)"; skipped=$((skipped+1)); return 0
  fi
  echo "OK      $1"
  echo "     -> $2/$3"
  moved=$((moved+1))
  apply_tags "$dst" $tl
}

# Replace an empty `title:` line inside frontmatter with a derived title.
set_title() {
  f="$1"; t="$2"
  [ -f "$f" ] || return 0
  if grep -q '^title: ".' "$f"; then echo "    TITLE already set"; return 0; fi
  if [ -n "$(tail -c 1 "$f" 2>/dev/null)" ]; then nonl=1; else nonl=0; fi
  # Temp file lives outside the vault: the vault mount can refuse unlink,
  # which would leave strays beside the notes (seen live on 2026-12-29).
  tmp=$(mktemp "${TMPDIR:-/tmp}/vaultcleanup.XXXXXX") || return 1
  awk -v t="$t" '
    BEGIN { inf=0; done=0 }
    {
      if (NR==1 && $0=="---") { inf=1; print; next }
      if (inf==1 && $0=="---") { inf=0; print; next }
      if (inf==1 && done==0 && $0 ~ /^title:[ \t]*$/) {
        print "title: \"" t "\""; done=1; next
      }
      print
    }
    END { exit (done==1 ? 0 : 3) }
  ' "$f" > "$tmp"
  rc=$?
  if [ $rc -ne 0 ]; then rm -f "$tmp"; echo "    TITLE skip (no empty title line)"; return 0; fi
  if [ "$nonl" = "1" ]; then perl -0777 -i -pe 's/\n\z//' "$tmp"; fi
  cat "$tmp" > "$f"
  rm -f "$tmp" 2>/dev/null
  echo "    TITLE   $t"
}

echo "=== Filing 18 loose notes ==="

# --- AI-Agents -------------------------------------------------------------
file_note "Apify Marketplace of ready-to-run tools for AI.md" \
          "AI-Agents" "Apify - Marketplace of ready-to-run tools for AI.md" \
          "scraping-data agent-infra"
file_note "Honcho open-source AI memory for agents.md" \
          "AI-Agents" "Honcho - open-source AI memory for agents 1.md" \
          "agent-infra saas-products"

# --- Companies-Products ----------------------------------------------------
file_note "AI-Powered Customer Communications Platform for SMBs & Enterprise.md" \
          "Companies-Products" "Aircall - AI-Powered Customer Communications Platform.md" \
          "saas-products"
file_note "Flowith 3.0 - Write, design, film and build on one canvas.md" \
          "Companies-Products" "Flowith 3.0 - Write, design, film and build on one canvas.md" \
          "saas-products"
file_note "FullEnrich — B2B Email & Phone Waterfall Enrichment.md" \
          "Companies-Products" "FullEnrich - B2B Email & Phone Waterfall Enrichment.md" \
          "saas-products scraping-data"
file_note "Member perks.md" \
          "Companies-Products" "21st.social - Member perks.md" \
          "saas-products startups"
file_note "Untitled Diagram.md" \
          "Companies-Products" "draw.io - Diagram software.md" \
          "saas-products"
file_note "Untitled Diagram 1.md" \
          "Companies-Products" "draw.io - Diagram software 1.md" \
          "saas-products"

# --- Infra-DevOps ----------------------------------------------------------
file_note "Libraries.dev Libraries and models for next-gen UI.md" \
          "Infra-DevOps" "Libraries.dev - Libraries and models for next-gen UI.md" \
          "web-frameworks"
file_note "Upstash Serverless Data Platform - Redis, Vector, Search.md" \
          "Infra-DevOps" "Upstash - Serverless Data Platform.md" \
          "databases saas-products"

# --- Reading ---------------------------------------------------------------
file_note "I Traced My Leaked Email to the Dark Web. Yours Is Probably There Too.md" \
          "Reading" "I Traced My Leaked Email to the Dark Web. Yours Is Probably There Too.md" \
          "privacy essays"

# --- Fun-Curiosities -------------------------------------------------------
file_note "GENESIS Understand life by creating it.md" \
          "Fun-Curiosities" "GENESIS - Understand life by creating it.md" \
          "fun"

# --- NYC-Local -------------------------------------------------------------
file_note "Subwaze.md" \
          "NYC-Local" "Subwaze - New York transit, made better.md" \
          "nyc fun"

# --- Misc ------------------------------------------------------------------
file_note "Ashar F. — Member of Technical Staff at Stealth AI Startup in New York, NY, US.md" \
          "Misc" "Ashar F. - Member of Technical Staff at Stealth AI Startup (Unifers).md" \
          "personal-sites"
file_note "Autism Spectrum Quotient.md" \
          "Misc" "Autism Spectrum Quotient 1.md" ""
file_note "Flights by The Weather Channel.md" \
          "Misc" "Flights by The Weather Channel.md" ""
file_note "Got two minutes? Let’s remember Allah together..md" \
          "Misc" "Billion Deeds - Remember Allah together.md" ""
file_note "Untitled.md" \
          "Misc" "MIT Fact Finding Report (Jan 2020).md" ""
set_title "$C/Misc/MIT Fact Finding Report (Jan 2020).md" "MIT Fact Finding Report (Jan 2020)"

echo
echo "SUMMARY: moved $moved, already filed $already, mv skipped $skipped, missing $missing, tagged $tagged, tag skipped $tagskip, tag failed $tagfail"

# --- Duplicate scan (always reports; only retires with RETIRE_DUPES=1) ------
echo
echo "=== Byte-identical duplicate scan (live SHA-256, built at run time) ==="
retired=0; identical=0
TS=$(date +%Y%m%d-%H%M%S)
while IFS= read -r one; do
  base="${one% 1.md}.md"
  [ -f "$base" ] || continue
  h1=$(sha "$one"); h2=$(sha "$base")
  [ -z "$h1" ] && continue
  rel="${one#"$VAULT"/}"
  if [ "$h1" = "$h2" ]; then
    identical=$((identical+1))
    if [ "${RETIRE_DUPES:-0}" = "1" ]; then
      mkdir -p "$HOME/.Trash"
      flat="${rel//\//__}"
      target="$HOME/.Trash/${TS}-${flat}"
      if mv -n "$one" "$target"; then
        if [ -f "$one" ]; then echo "  TRASH-SKIP $rel"; else echo "  RETIRED    $rel"; retired=$((retired+1)); fi
      else
        echo "  TRASH-FAIL $rel"
      fi
    else
      echo "  IDENTICAL  $rel  (retirable)"
    fi
  else
    echo "  DIFFERS    $rel  ($(wc -c <"$one") b vs $(wc -c <"$base") b) — left alone"
  fi
done < <(find "$C" -type f -name '* 1.md' | sort)
echo "dupe scan: $identical byte-identical pair(s), retired $retired"
