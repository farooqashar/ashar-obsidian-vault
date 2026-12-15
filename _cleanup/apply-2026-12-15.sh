#!/usr/bin/env bash
# Vault cleanup — 2026-12-15.  Idempotent; re-running is a no-op.
# Usage:  ./apply-2026-12-15.sh              file + rename + tag
#         RETIRE_DUPES=1 ./apply-2026-12-15.sh   also retire byte-identical dupes to ~/.Trash
set -uo pipefail

VAULT="${VAULT:-$HOME/Desktop/Projects/ashar-mac}"
C="$VAULT/Clippings"
[ -d "$C" ] || { echo "FATAL: no Clippings/ at $C"; exit 1; }

PY="${PY:-python3}"
command -v "$PY" >/dev/null || { echo "FATAL: python3 not found"; exit 1; }

moved=0; already=0; skipped=0; tagged=0; tagskip=0; tagfail=0

# src basename | dest subfolder | dest basename | tags (comma separated)
PLAN='
A Visual Guide to Agent Harnesses.md|Reading|A Visual Guide to Agent Harnesses.md|essays,coding-agents
Advent of Code 2026.md|Fun-Curiosities|Advent of Code 2026.md|fun
An announcement from Superlogical.md|Infra-DevOps|An announcement from Superlogical.md|devops-practice,coding-agents
Attention (Really) Is All You Need.md|Reading|Attention (Really) Is All You Need.md|essays
Autism Spectrum Quotient.md|Misc|Autism Spectrum Quotient.md|
Cloudflare will be fully post-quantum in 2027.md|Infra-DevOps|Cloudflare will be fully post-quantum in 2027.md|cloudflare,privacy
Continuous Exploration.md|Companies-Products|Discovery Loop - Continuous Exploration.md|saas-products,startups
Evangelion UI React components for alarms, telemetry and control rooms.md|Infra-DevOps|Evangelion UI - React components for alarms, telemetry and control rooms.md|web-frameworks
Industrial User Interface design system.md|Infra-DevOps|OpenBridge - Industrial User Interface design system.md|web-frameworks
Lean Programming Language.md|Infra-DevOps|Lean Programming Language.md|devops-practice
RAADS–R.md|Misc|RAADS–R.md|
State of AI 2026.md|Reading|State of AI 2026 (OpenRouter).md|essays,llm-providers
The Organizational AI Gap.md|Reading|The Organizational AI Gap.md|essays
Trending Quizzes.md|Fun-Curiosities|uQuiz - Trending Quizzes.md|fun
Vayo. Where your trips live..md|Companies-Products|Vayo - Where your trips live.md|saas-products,startups
What is a Honeypot in Cybersecurity?.md|Infra-DevOps|What is a Honeypot in Cybersecurity.md|networking,privacy
gastownhallgastown Gas Town - multi-agent workspace manager.md|AI-Agents|gastown - multi-agent workspace manager (GitHub).md|agent-infra,coding-agents
ngrok deliver your apps, APIs, and AI on local and prod.md|Infra-DevOps|ngrok - deliver your apps, APIs, and AI on local and prod 1.md|networking,devops-practice
'

# ---- tag helper -------------------------------------------------------
# Inserts tags after the  - "clippings"  line, but only if the note has no
# topical tag yet.  The opening --- delimiter is NOT counted as a tag line.
TAGGER="$(mktemp)"; trap 'rm -f "$TAGGER"' EXIT
cat > "$TAGGER" <<'PYEOF'
import sys,re
path=sys.argv[1]; want=[t for t in sys.argv[2].split(',') if t]
if not want: print("NOTAGS"); sys.exit(0)
raw=open(path,encoding='utf-8').read()
if not raw.startswith('---'): print("NOFM"); sys.exit(2)
end=raw.find('\n---',3)
if end<0: print("NOFM"); sys.exit(2)
head=raw[3:end]
lines=head.split('\n')
# locate the tags: block
ti=None
for i,l in enumerate(lines):
    if re.match(r'^tags:\s*$',l): ti=i; break
if ti is None: print("NOTAGBLOCK"); sys.exit(2)
existing=[]
for l in lines[ti+1:]:
    if re.match(r'^  - ',l): existing.append(l.strip()[2:].strip().strip('"'))
    elif l.strip()=='' : continue
    else: break
topical=[t for t in existing if t!='clippings']
if topical: print("SKIP:"+",".join(topical)); sys.exit(0)
anchor='  - "clippings"'
if anchor not in lines: print("NOANCHOR"); sys.exit(2)
ai=lines.index(anchor)
new=lines[:ai+1]+['  - "%s"'%t for t in want]+lines[ai+1:]
out='---'+'\n'.join(new)+raw[end:]
open(path,'w',encoding='utf-8').write(out)
print("TAGGED:"+",".join(want))
PYEOF

echo "== filing =="
while IFS='|' read -r src sub dst tags; do
  [ -z "${src:-}" ] && continue
  S="$C/$src"; D="$C/$sub/$dst"
  if [ -f "$S" ]; then
    mkdir -p "$C/$sub"
    if [ -e "$D" ]; then
      echo "SKIP  collision, left loose: $src  ->  $sub/$dst"; skipped=$((skipped+1)); continue
    fi
    mv -n "$S" "$D"
    if [ -f "$D" ] && [ ! -e "$S" ]; then
      echo "OK    moved: $src  ->  $sub/$dst"; moved=$((moved+1))
    else
      echo "SKIP  mv did not take: $src"; skipped=$((skipped+1)); continue
    fi
  elif [ -f "$D" ]; then
    echo "OK    already filed: $sub/$dst"; already=$((already+1))
  else
    echo "SKIP  missing at both ends: $src"; skipped=$((skipped+1)); continue
  fi
  r="$("$PY" "$TAGGER" "$D" "$tags" 2>&1)"; rc=$?
  case "$r" in
    TAGGED:*)  echo "      tags + ${r#TAGGED:}"; tagged=$((tagged+1)) ;;
    SKIP:*)    echo "      tags already present (${r#SKIP:})"; tagskip=$((tagskip+1)) ;;
    NOTAGS)    echo "      left untagged by design"; tagskip=$((tagskip+1)) ;;
    *)         echo "      TAG FAILED rc=$rc: $r"; tagfail=$((tagfail+1)) ;;
  esac
done <<< "$PLAN"

echo
echo "moved $moved, already filed $already, mv skipped $skipped, tagged $tagged, tag skipped $tagskip, tag failed $tagfail"

# ---- duplicate retirement (opt-in) ------------------------------------
if [ "${RETIRE_DUPES:-0}" = "1" ]; then
  echo
  echo "== retiring byte-identical duplicates to ~/.Trash =="
  TS="$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$HOME/.Trash"
  "$PY" - "$C" <<'PYEOF' > "$HOME/.dupe-plan.$$"
import os,sys,re,hashlib,collections
C=sys.argv[1]
def src(p):
    try: t=open(p,encoding='utf-8',errors='replace').read(4000)
    except Exception: return ''
    m=re.search(r'^source:\s*"?([^"\n]+)"?\s*$',t,re.M)
    return (m.group(1).split('?')[0].rstrip('/').lower() if m else '')
g=collections.defaultdict(list)
for root,_,fs in os.walk(C):
    for f in fs:
        if f.endswith('.md'):
            p=os.path.join(root,f); u=src(p)
            if u: g[u].append(p)
for u,ps in g.items():
    if len(ps)<2: continue
    hs={p:hashlib.sha256(open(p,'rb').read()).hexdigest() for p in ps}
    for h in set(hs.values()):
        same=sorted([p for p in ps if hs[p]==h])
        if len(same)<2: continue
        # keep the plain name, retire the " 1"-style copies
        keep=sorted(same,key=lambda p:(bool(re.search(r' \d+\.md$',os.path.basename(p))),len(p)))[0]
        for p in same:
            if p!=keep: print(h+"\t"+p+"\t"+keep)
PYEOF
  SHA() { if command -v shasum >/dev/null; then shasum -a 256 "$1" | awk '{print $1}'; else sha256sum "$1" | awk '{print $1}'; fi; }
  n=0
  while IFS=$'\t' read -r h dupe keep; do
    [ -z "${dupe:-}" ] && continue
    [ -f "$dupe" ] && [ -f "$keep" ] || { echo "SKIP  gone: $dupe"; continue; }
    h1="$(SHA "$dupe")"
    h2="$(SHA "$keep")"
    if [ "$h1" != "$h2" ]; then echo "SKIP  no longer identical: ${dupe#$C/}"; continue; fi
    rel="${dupe#$C/}"; flat="${rel//\//__}"
    mv -n "$dupe" "$HOME/.Trash/${TS}__${flat}"
    if [ ! -e "$dupe" ]; then echo "OK    retired: $rel  (kept ${keep#$C/})"; n=$((n+1))
    else echo "SKIP  mv did not take: $rel"; fi
  done < "$HOME/.dupe-plan.$$"
  rm -f "$HOME/.dupe-plan.$$"
  echo "retired $n"
fi
