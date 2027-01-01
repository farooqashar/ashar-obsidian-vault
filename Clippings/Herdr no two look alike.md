---
title: "Herdr: no two look alike"
source: "https://herdr.dev/"
author:
published:
created: 2026-12-30
description: "Herdr is a native app for running coding agents. Your agent can change any part of it, from the sidebar to whole new panels. Close it and your agents keep working."
tags:
  - "clippings"
---
## ##See who needs you

Each agent tells Herdr whether it's working, done or waiting on you. The sidebar and the tab show which one needs you, so you can stop checking the rest.

Use a **space** for each repo and a **tab** for each task.

Herdr

Spaces+

This computer+

Wwebsitemain

Ccoremaster

Ppluginsmain

macbook+

Eextensionsmain

vps+

Sservice-apimaster

Agents

website

pricing page4m

pricing page4m

og tags4m

blog pass9m

docs nav2m

core

doc comments6m

plugins

readme12m

service-api

metrics3m

extensions

tests18m

Settings

Add machine

Claude Code~/code/website

Claude Code v2.1.309

Opus 5.5 · Claude Max

~/code/website

❯ look at the pricing section in src/pages/index.astro and tighten its copy: shorter sentences, one idea each. edit the file and list what you changed.

⏺

I'll read the pricing section first.

⏺ Read(src/pages/index.astro)

⎿ Read 214 lines

⏺ Update(src/pages/index.astro)

⎿ Updated src/pages/index.astro with 2 additions and 2 removals

118 - \<p>Herdr is free for individuals and it will always stay free for individuals.\</p>

118 + \<p>Free for individuals. Forever.\</p>

119 - \<p>Teams get shared spaces, machines everyone can reach, and priority support.\</p>

⏺

Done. Two changes:  
1\. The free line is now two short sentences.  
2\. The team line keeps one idea and drops the support promise.

✻ Worked for 68s

❯

⏵⏵ bypass permissions on (shift+tab to cycle)

Codex~/code/website

\>\_ Codex (v0.94.0)

model: gpt-6-luna low

directory: ~/code/website

› Ask Codex to do anything

gpt-6-luna low · ~/code/website

This computer

main

9 agents

⌘ Shift P commands

## ##Close it, they keep working

Your agents run in **herdr-core**, a small server on your machine, not in the window. Quit the app, update it or let it crash, and every terminal is still where you left it.

```md
~ quit herdr
~ hc ls
ID          AGENT        WHERE                       STATUS
t1          Claude Code  website / pricing page      working
t2          Codex        website / pricing page      working
t3          Claude Code  website / og tags           working
t4          Codex        website / blog pass         idle
t5          Claude Code  website / docs nav          needs you
t6          Claude Code  core / doc comments         working
t7          Codex        plugins / readme            idle
vps/t8      Pi           service-api / metrics       working
macbook/t9  Amp          extensions / tests          idle

~ hc events
16:04:53  t1          website / pricing page      working16:04:53  t5          website / docs nav          needs you
```

[More about herdr-core →](https://herdr.dev/core/)

## ##Every machine in one sidebar

Add any machine you can reach over SSH, like a server, a VM or a cloud sandbox. Its spaces and agents show up in the same sidebar under its name, and you start agents there the same way.

Herdr

Spaces+

This computer+

Wwebsitemain

Ccoremaster

Ppluginsmain

macbook+

Eextensionsmain

vps+

Sservice-apimaster

Agents

website

pricing page4m

pricing page4m

og tags4m

blog pass9m

docs nav2m

core

doc comments6m

plugins

readme12m

service-api

metrics3m

extensions

tests18m

Settings

Add machine

Claude Code~/code/website

Claude Code v2.1.309

Opus 5.5 · Claude Max

~/code/website

❯ look at the pricing section in src/pages/index.astro and tighten its copy: shorter sentences, one idea each. edit the file and list what you changed.

⏺

I'll read the pricing section first.

⏺ Read(src/pages/index.astro)

⎿ Read 214 lines

⏺ Update(src/pages/index.astro)

⎿ Updated src/pages/index.astro with 2 additions and 2 removals

118 - \<p>Herdr is free for individuals and it will always stay free for individuals.\</p>

118 + \<p>Free for individuals. Forever.\</p>

119 - \<p>Teams get shared spaces, machines everyone can reach, and priority support.\</p>

⏺

Done. Two changes:  
1\. The free line is now two short sentences.  
2\. The team line keeps one idea and drops the support promise.

✻ Worked for 68s

❯

⏵⏵ bypass permissions on (shift+tab to cycle)

Codex~/code/website

\>\_ Codex (v0.94.0)

model: gpt-6-luna low

directory: ~/code/website

› Ask Codex to do anything

gpt-6-luna low · ~/code/website

This computer

main

9 agents

⌘ Shift P commands

```md
# or ask your agent: "add my server vps"
hc machine add vps
```

Its agents keep running there while your laptop sleeps or the app is closed.

## ##Change anything

Herdr keeps its layout, sidebar, tabs, keys and themes as plain files in `~/.config/herdr-app`. An `AGENTS.md` in there explains them to your agent. You say what you want and your agent writes it.

```md
~/.config/herdr-app/
├── AGENTS.md        what your agent can change
├── settings.json    fonts, theme, sounds
├── keys.json
├── layouts/
│   ├── main.json
│   └── board.json
├── mods/
│   ├── agents/main.js
│   └── tabs/main.js
└── themes/
```
```md
❯ put a timer on each tab: how long its agent has been working

⏺ Update(mods/tabs/main.js)
  ⎿  Updated mods/tabs/main.js with 6 additions and 1 removal

⏺ Done. Each tab shows how long its agent has been at it.
```

[1009 layouts people built →](https://herdr.dev/gallery/) [1991 mods people built →](https://herdr.dev/gallery/?type=mods)

## ##Any agent

Herdr runs real terminals, so your agents work the way they do now. Agents that support **OSC 7501**, an open status protocol, also show whether they're working, done or need you. Your own script can do it with one line.

```md
# one line, and your own script is an agent too
printf '\e]7501;state=blocked:app=my-agent\e\\'
```

## ##Open source

The app, herdr-core and Herdr TUI are open source under Apache 2.0. You can read the code, change it, or build your own app on top of herdr-core.

[herdrdev/herdr-app →](https://github.com/herdrdev/herdr-app) [herdrdev/herdr-core →](https://github.com/herdrdev/herdr-core) [herdrdev/herdr →](https://github.com/herdrdev/herdr)

## ##Questions

What is Herdr?

A native app for running coding agents. They run in herdr-core, so they keep going when you close the window, and your agent can change any part of the app.

How is it different from Herdr TUI?

Herdr TUI is the original Herdr: a terminal app with its own server. This is a new, separate program built on herdr-core. They don't share agents, so what runs in one doesn't show up in the other. Herdr TUI keeps working, and everything for it is at [herdr.dev/tui](https://herdr.dev/tui/).

Which agents does it work with?

Anything that runs in a terminal. Agents that speak **OSC 7501**, an open protocol for reporting status, also show whether they're working, done or need you. An agent that doesn't speak it still runs, just without a status.

My agent doesn't show up in the agents list

The list shows agents that report their status through OSC 7501, so check these:

- Older versions of an agent may not report it yet. Update the agent.
- An agent running inside tmux within Herdr can't report through tmux. Run it in a Herdr pane directly.
- Agents started in Herdr TUI live in its own server, so they don't show up in the app.
What happens when I quit, update or reboot?

Quitting or updating the app changes nothing: every agent keeps running in herdr-core. If the machine reboots or herdr-core stops, the programs stop too. Their panes come back with a shell in the same folder, but Herdr doesn't restart an agent or resume its work in progress. Start it again and carry on.

Which systems does it run on?

macOS (Apple silicon), Linux (x86\_64 and arm64) and Windows (x86\_64). Other machines join over SSH, whatever they run. On your phone: iPhone, iPad and Android, from the App Store and Google Play.

Is it free?

Yes. The app, herdr-core and Herdr TUI are all open source.