#!/bin/bash
# Vault cleanup — 2026-12-02. Idempotent: re-running is a no-op.
# Files 27 loose notes from Clippings/ into the settled taxonomy, cleans filenames,
# adds topical tags. Never deletes. mv -n everywhere.
# RETIRE_DUPES=1 additionally retires byte-identical duplicate pairs to ~/.Trash.
set -uo pipefail
VAULT="${VAULT:-$HOME/Desktop/Projects/ashar-mac}"
C="$VAULT/Clippings"
[ -d "$C" ] || { echo "FATAL: $C not found"; exit 1; }

moved=0; already=0; skipped=0; tagged=0; tagskip=0; tagfail=0

# ---- plan: SRC | DEST_FOLDER | DEST_NAME | TAGS(comma) ----
PLAN=$(cat <<'EOF'
About — Runta.md|AI-Agents|Runta - About.md|agent-infra,startups
Agent Skills Overview.md|AI-Agents|Agent Skills Overview 1.md|agent-infra,coding-agents
Build Secure AI Applications.md|AI-Agents|Promptfoo - Build Secure AI Applications.md|agent-infra,privacy
Epochal.md|AI-Agents|Epochal.md|agent-infra,startups
Freebuff The free coding agent.md|AI-Agents|Freebuff - The free coding agent.md|coding-agents,startups
Google Workspace Updates Simplifying agent access while keeping organizations in control MCP servers, CLI, standardized usage tiers, and admin policies.md|AI-Agents|Google Workspace - Simplifying agent access for organizations.md|agent-infra,saas-products
Hai phone calls, handled by your AI assistant.md|AI-Agents|Hai - phone calls, handled by your AI assistant.md|agent-infra,startups
agent-gossip — Agents that talk to each other..md|AI-Agents|agent-gossip - Agents that talk to each other.md|agent-infra,networking
agent-habilisagent-gossip Gossip based peer-to-peer communication protocol for AI agents, built on the A2A protocol..md|AI-Agents|agent-gossip - P2P protocol for AI agents (GitHub).md|agent-infra,networking
Bitnami Secure Images.md|Infra-DevOps|Bitnami Secure Images.md|containers,devops-practice
Free SSL Certificates and SSL Tools.md|Infra-DevOps|ZeroSSL - Free SSL Certificates and SSL Tools.md|networking,privacy
Introduction.md|Infra-DevOps|Jaeger - Introduction.md|observability,devops-practice
OpenAI and Cisco introduce Shirudo.md|Infra-DevOps|OpenAI and Cisco introduce Shirudo.md|devops-practice,privacy
OpenTelemetry Demo Docs.md|Infra-DevOps|OpenTelemetry Demo Docs.md|observability,containers
Publish to the web in one command.md|Infra-DevOps|Surge - Publish to the web in one command.md|personal-sites,devops-practice
Rclone syncs your files to cloud storage.md|Infra-DevOps|Rclone syncs your files to cloud storage.md|devops-practice
Secure Authentication & Ship Faster.md|Infra-DevOps|Auth0 - Secure Authentication.md|saas-products,privacy
1 Month Free  Music Streaming app online.md|Companies-Products|Deezer - Music Streaming app online.md|saas-products
High Fidelity Music Streaming.md|Companies-Products|TIDAL - High Fidelity Music Streaming.md|saas-products
How to Make Money With AI Sell Agent Skills.md|Companies-Products|Agensi - Sell Agent Skills.md|saas-products,agent-infra
Peec AI - AI Search Platform for Marketing Teams.md|Companies-Products|Peec AI - AI Search Platform for Marketing Teams.md|saas-products,startups
Semrush Your Unfair Advantage for Growing Brand Visibility.md|Companies-Products|Semrush - Growing Brand Visibility.md|saas-products,scraping-data
Tactiq AI Note Taker for Google Meet, Zoom & Teams.md|Companies-Products|Tactiq - AI Note Taker for Google Meet, Zoom & Teams.md|saas-products,startups
ThankView.md|Companies-Products|ThankView.md|saas-products
Reading Urdu Textbook Pages at a Fraction of the Cost.md|Reading|Reading Urdu Textbook Pages at a Fraction of the Cost.md|essays,llm-providers
Running a Software Factory Efficiently at Uber Scale.md|Reading|Running a Software Factory Efficiently at Uber Scale.md|essays,coding-agents
The Lost Boys.md|NYC-Local|The Lost Boys.md|nyc
EOF
)

# ---- tagger: insert tag lines after '  - "clippings"'; skip if a topical tag exists ----
addtags() { python3 - "$1" "$2" <<'PY'
import sys,io
p,tags=sys.argv[1],[t for t in sys.argv[2].split(',') if t]
raw=open(p,'rb').read(); t=raw.decode('utf-8')
if not t.startswith('---'): print("TAGFAIL no-frontmatter"); sys.exit(2)
end=t.find('\n---',3)
if end<0: print("TAGFAIL no-frontmatter-end"); sys.exit(2)
head=t[3:end]
# walk frontmatter; count dash-lines ONLY inside the tags: block (skip opening --- delimiter)
lines=head.split('\n'); cur=None; existing=[]; idx=None
for i,ln in enumerate(lines):
    s=ln.strip()
    if s=='---' or s=='': continue
    if not ln.startswith(('  ','\t')) and ':' in ln and not s.startswith('- '):
        cur=ln.split(':',1)[0].strip(); continue
    if s.startswith('- ') and cur=='tags':
        v=s[2:].strip().strip('"').strip("'")
        existing.append(v)
        if v=='clippings': idx=i
if [x for x in existing if x!='clippings']: print("TAGSKIP already-tagged"); sys.exit(3)
if idx is None: print("TAGFAIL no-clippings-anchor"); sys.exit(2)
new=[x for x in tags if x not in existing]
if not new: print("TAGSKIP nothing-to-add"); sys.exit(3)
lines[idx:idx+1]=[lines[idx]]+['  - "%s"'%x for x in new]
out='---'+'\n'.join(lines)+t[end:]
exp=len(raw)+sum(len(('  - "%s"\n'%x).encode()) for x in new)
b=out.encode('utf-8')
if len(b)!=exp: print("TAGFAIL byte-guard %d!=%d"%(len(b),exp)); sys.exit(2)
if not b.startswith(raw[:raw.find(b'  - "clippings"')]): print("TAGFAIL prefix-guard"); sys.exit(2)
open(p,'wb').write(b); print("TAGGED "+",".join(new))
PY
}

while IFS='|' read -r src folder name tags; do
  [ -z "${src:-}" ] && continue
  mkdir -p "$C/$folder"
  if [ -f "$C/$src" ]; then
    if [ -e "$C/$folder/$name" ]; then
      echo "SKIP  collision: $folder/$name already exists, left $src loose"; skipped=$((skipped+1)); continue
    fi
    mv -n "$C/$src" "$C/$folder/$name"
    if [ -f "$C/$folder/$name" ] && [ ! -f "$C/$src" ]; then
      echo "OK    moved: $src -> $folder/$name"; moved=$((moved+1))
    else
      echo "SKIP  mv did not take: $src"; skipped=$((skipped+1)); continue
    fi
  elif [ -f "$C/$folder/$name" ]; then
    echo "OK    already filed: $folder/$name"; already=$((already+1))
  else
    echo "SKIP  missing: $src (and no $folder/$name)"; skipped=$((skipped+1)); continue
  fi
  out=$(addtags "$C/$folder/$name" "$tags"); rc=$?
  case $rc in
    0) echo "      tags: $out"; tagged=$((tagged+1));;
    3) echo "      tags: $out"; tagskip=$((tagskip+1));;
    *) echo "      tags: $out"; tagfail=$((tagfail+1));;
  esac
done <<< "$PLAN"

echo
echo "SUMMARY moved $moved, already filed $already, mv skipped $skipped, tagged $tagged, tag skipped $tagskip, tag failed $tagfail"

# ---- optional: retire byte-identical duplicate pairs to ~/.Trash ----
if [ "${RETIRE_DUPES:-0}" = "1" ]; then
  echo; echo "RETIRE_DUPES=1 — scanning for byte-identical pairs (hashes computed now, not from any report)"
  TS=$(date +%Y%m%d-%H%M%S); mkdir -p "$HOME/.Trash"; r=0
  python3 - "$C" <<'PY' | while IFS='|' read -r keep dupe; do
import sys,os,glob,hashlib,re,collections
C=sys.argv[1]; m=collections.defaultdict(list)
for p in glob.glob(os.path.join(C,'**','*.md'),recursive=True):
    t=open(p,encoding='utf-8',errors='replace').read()
    s=''
    for ln in t[:2000].split('\n'):
        if ln.startswith('source:'): s=ln.split(':',1)[1].strip().strip('"'); break
    if s: m[s].append(p)
for s,v in m.items():
    if len(v)<2: continue
    h=collections.defaultdict(list)
    for p in v: h[hashlib.sha256(open(p,'rb').read()).hexdigest()].append(p)
    for _,g in h.items():
        if len(g)<2: continue
        g.sort(key=lambda p: (bool(re.search(r'\s\d+\.md$',p)), len(p)))
        for d in g[1:]: print(g[0]+'|'+d)
PY
    rel="${dupe#$C/}"; flat="${rel//\//__}"
    if [ -f "$dupe" ]; then
      mv -n "$dupe" "$HOME/.Trash/${TS}__${flat}" && echo "OK    retired: $rel (identical to ${keep#$C/}) -> ~/.Trash/${TS}__${flat}"
    fi
  done
  echo "RETIRE done"
fi
