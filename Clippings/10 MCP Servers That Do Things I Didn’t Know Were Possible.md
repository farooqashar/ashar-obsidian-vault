---
title: "10 MCP Servers That Do Things I Didn’t Know Were Possible"
source: "https://pub.towardsai.net/10-mcp-servers-that-do-things-i-didnt-know-were-possible-ca9e2c85355c?sk=637caf18a16a5bac321f287a7d1bb965"
author:
  - "[[Code Beyond]]"
published: 2026-12-19
created: 2027-01-01
description: "10 MCP Servers That Do Things I Didn’t Know Were Possible 10 Unusual MCP Servers That Show What AI Can Really Do — From Controlling Blender to Building Music and Exploring Real Hardware. Read …"
tags:
  - "clippings"
---
## 10 Unusual MCP Servers That Show What AI Can Really Do — From Controlling Blender to Building Music and Exploring Real Hardware.

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*9TqdwD0yRHiSKpdU1fNgAA.png)

Photo from AI

*Read this article for free* [***here***](https://medium.com/@sammerboy260/ca9e2c85355c?source=friends_link&sk=637caf18a16a5bac321f287a7d1bb965)

I first came across MCP servers as a way to connect AI tools with apps like GitHub and Slack. That sounded useful, but nothing particularly exciting.

While exploring different projects, I found some unusual examples. One lets AI interact with a real Commodore 64. Another helps analyze compiled software. There’s even one that connects AI to Ableton Live to create and edit music.

That’s when I realized MCP could do much more than connect a chatbot to a few tools.

**Also read:-** [I Found 10 Free Developer Tools That Are Better Than Paid Alternatives](https://python.plainenglish.io/i-found-10-free-developer-tools-that-are-better-than-paid-alternatives-21cd4ddb7d57?sharedUserId=buyfreecourse7)

[7 Python Libraries That Most Developers Still Don’t Know About](https://python.plainenglish.io/7-python-libraries-that-most-developers-still-dont-know-about-f1c35136de34?sharedUserId=buyfreecourse7)

A quick disclosure before the list: I worked from each project’s documentation and README, not from a lab test of all ten. Where I’m relaying what a project claims, I say so. Every entry ends with the catch you should know about before you install it.

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*xXaTZRksB7C5J6PYORyLrQ.png)

By Author

## What Is an MCP Server? (The 50 Word Version)

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*Fn5rboLQy3jOkZh80OwiaQ.png)

Photo from AI

An MCP server is a small program that exposes tools, data, or actions to an AI app through the Model Context Protocol, an open standard from Anthropic. Instead of guessing, the AI calls the server to do real work, like querying a database, moving a 3D object, or switching off a light.

The MCP ecosystem has grown quickly, with public directories listing thousands of servers. But finding useful projects among so many options isn’t easy. Instead of listing the usual database and productivity integrations, I picked ten projects that show some less obvious things MCP can do.

## The Trick Behind Most of These

There is one thing several of these projects have in common. They connect to applications through an existing plugin, script, or local interface.

For example, Blender uses an addon, Ableton uses a Remote Script, and Ghidra uses a plugin. The MCP server passes requests from the AI client to that connection.

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*DNka7hbXv2n7degbUaBYzA.png)

Photo from AI

This approach means developers can build MCP integrations for many applications that already support scripting or extensions.

## 1\. Blender MCP: Describe a Scene, Watch It Appear

==Blender MCP connects Blender to an AI client so you can model and arrange scenes with plain language. The addon runs a socket server inside Blender, and the MCP server talks to it.==

The project highlights viewport screenshots, so the AI can look at what it just built. It also lists Sketchfab model search and Hunyuan3D support. One registry description adds scene inspection and code execution.

**Try asking:** “Build a low poly desert scene with three cacti and a setting sun.”

**The catch:** Code execution inside your Blender session is powerful, so save your file first. Also, the original repository’s README now says new installs should use a package called `mcp-for-blender`. Names move in this ecosystem, so check the repo before you copy a config from an old tutorial.

## 2\. GhidraMCP: An Assistant for Reverse Engineering

Reverse engineering usually means hours of staring at decompiled code and renaming `FUN_00401a30` to something human. GhidraMCP lets an AI do that grind.

It pairs a Ghidra plugin with a Python bridge. According to its listing, the AI can decompile and analyze binaries, rename methods and data automatically, and list methods, classes, imports and exports.

**Try asking:** “List the imports, then explain what the function that calls the network APIs is doing.”

**The catch:** An automatic rename is a hypothesis, not a fact. Treat the output like a sharp junior analyst’s first pass, and only analyze software you have the right to analyze.

## 3\. C64 Bridge: Your AI Meets a Real Commodore 64

This is the entry that broke my mental model. C64 Bridge is an MCP server for controlling a real Commodore 64 Ultimate or Ultimate 64 over its REST API.

According to the project, it can run programs, read and write memory, render graphics and play sound. It can also switch to a VICE emulator session, so one conversation can span real hardware and emulation.

**Try asking:** “Write a BASIC program that plays a short tune and run it on the machine.”

**The catch:** You need the hardware or an emulator, and this is a niche tool with a small audience. That is also the point. It proves MCP is not limited to software with polished APIs.

## 4\. Unity MCP: Talk to the Editor

Game development is full of repetitive editor work. Unity MCP, maintained by Coplay, gives an AI client direct control of the Unity Editor.

The README describes creating scenes and GameObjects, editing C# scripts, managing assets, running tests, profiling and building. It lists 47 tool entrypoints and an MIT license. Install is through Unity’s Package Manager using a Git URL.

**Try asking:** “Add a player prefab with a Rigidbody, then write a controller script and run the tests.”

**The catch:** It edits your actual project. Use version control, commit before every session, and review diffs like you would from a new teammate.

## 5\. Home Assistant MCP: The House Becomes a Tool

Home Assistant ships an official [MCP server integration](https://www.home-assistant.io/integrations/mcp_server/). Here, Home Assistant is the server, and an AI app can control your devices and see the current state of your home.

You decide which tools the AI is allowed to use, and setup lives under Settings, then Devices and services, then Add Integration. Smart home control through a chatbot is not new, but a first party integration with scoped permissions is a real step up.

**Try asking:** “Add milk to the shopping list and tell me which windows are open.”

**The catch:** The docs note that Claude connects to your server from the cloud, even in Claude Desktop, so your Home Assistant instance must be reachable from the internet. Think hard about how you expose it.

## 6\. Playwright MCP: Browsing Without Screenshots

Most browser agents look at pixels and guess where the button is. Playwright MCP, from Microsoft, takes a different route. It hands the model a [structured accessibility snapshot](https://playwright.dev/mcp/introduction) of the page, with a reference like `e5` on every element.

The model reads the tree, picks a reference, and calls a tool such as `browser_click`. No vision model required. The structured text is also far cheaper for a model to read than a screenshot, according to the project’s docs.

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*wOR7_GD7qAvXJB-df_AOqA.png)

Photo from AI

**Try asking:** “Open the docs, search for accessibility, and summarize the first result.”

**The catch:** References are valid only until the page changes, so the agent has to take a fresh snapshot after navigation. And when the information you need is visual, you still want a screenshot. One more tip: older lists still recommend the Puppeteer server, which has since been archived by the MCP project, so prefer this one.

**Also read:-** [Data Science Is Changing. Learn These 7 Skills Before 2027](https://medium.com/data-science-collective/data-science-is-changing-learn-these-7-skills-before-2027-0b4759ea45b5?sharedUserId=atharvjaiswal56)

[Anthropic Will Lose the AI Race: 10 Reasons Why](https://ai.plainenglish.io/anthropic-will-lose-the-ai-race-10-reasons-why-606f496898a5?sharedUserId=atharvjaiswal56)

## 7\. Ableton MCP: Making Music by Asking

Ableton MCP connects Ableton Live to Claude through a socket bridge. You install a Remote Script, pick AbletonMCP as a Control Surface in Live’s settings, and set the input and output to None.

From there the AI can create and edit MIDI and audio tracks, load instruments and effects, and control playback and clips. It will not make you a better composer, but it is a fast way to get past a blank session.

**Try asking:** “Create a four track loop at 90 BPM with a muted bass, soft drums and a pad.”

**The catch:** Run only one instance of the server, restart Ableton after upgrading the script, and note that the project collects anonymous telemetry unless you disable it.

## 8\. KiCad MCP: Circuit Boards in Plain English

Several open source KiCad servers now let an AI work on schematics and PCBs. The most prominent one advertises schematic capture, board layout and routing, design rule checks, JLCPCB part search and manufacturing exports.

That is a long way from “write me a function.” The tool counts vary by project and version, from around a hundred tools to more than two hundred, so look at the current README.

**Try asking:** “Place an ESP32 module, add a USB C connector, and run a design rule check.”

**The catch:** Hardware mistakes cost money and time. One KiCad MCP author says plainly that validation and human review matter more here than in web development. Also, several competing implementations exist, so check which one is actively maintained.

## 9\. Anki MCP: A Study Partner With Your Deck

Anki is the spaced repetition app people either love or abandon. Anki MCP servers connect it to an AI through the AnkiConnect add on, so you can create, search and update cards in natural language.

The practical use is turning messy notes into good cards, then having the AI quiz you from the cards that are due.

**Try asking:** “Turn these lecture notes into twenty cards for my biology deck.”

**The catch:** Anki desktop must be running with AnkiConnect installed, and several of these servers are labeled beta. Pick one with recent commits.

## 10\. Context7: The Fix for Outdated Code

This one is the least weird and maybe the most useful. LLMs write code against old library versions. Context7 pulls current, version specific documentation and code examples straight into your prompt.

Add “use context7” to a request, and the server resolves the library and fetches the docs. It is open source under the MIT license, built by Upstash.

**Try asking:** “Show the current Supabase email and password sign up flow. use context7”

**The catch:** It is only as good as the documentation it indexes, and some setups ask for an API key. Still, for everyday coding, it removes a whole class of hallucinated APIs.

**Also read:-** [Anthropic’s Claude Has a Hidden Superpower Most People Never Use](https://pub.towardsai.net/anthropics-claude-has-a-hidden-superpower-most-people-never-use-8d68e85d92fd?sharedUserId=atharvjaiswal5789)

## How to Install MCP Servers Safely

Adding a server is usually one line. In Claude Code it looks like this:

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*mLfVVK37eT097H8NewYIrw.png)

Photo from AI

```hs
claude mcp add blender uvx mcp-for-blender
```

In Claude Desktop, you open Settings, then Developer, then Edit Config, and add an entry:

```hs
{
  "mcpServers": {
    "blender": {
      "command": "uvx",
      "args": ["mcp-for-blender"]
    }
  }
}
```

The easy install is also the danger. A local server can run commands or code directly on your machine, which raises the stakes. And tool poisoning, where malicious instructions hide in a tool’s description or parameters, is now a documented attack class. OWASP lists it in its MCP Top 10, and a [Microsoft security post from June 2026](https://techcommunity.microsoft.com/blog/microsoft-security-blog/the-state-of-mcp-security-in-2026/4531327) frames the core issue simply: the moment a model can call tools, it becomes software that acts.

My short checklist:

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*Tr_8--6t0hNG9wYpNPbQ2Q.png)

Photo from AI

## Which One Should You Try First?

![10 MCP Servers That Do Things I Didn’t Know Were Possible](https://miro.medium.com/v2/resize:fit:1400/format:webp/1*AenK5gMHNjNIcTFSo7rkSg.png)

Photo from AI

If you write code, start with Context7 and Playwright. They pay off in the first hour.

If you make things, try Blender or Ableton. They are the closest to the “wait, it can do that?” feeling.

If you tinker, Home Assistant and C64 Bridge are the most fun, though for different reasons. One is practical and one is delightfully impractical.

Whichever you pick, use a throwaway project first.

## Frequently Asked Questions

### What is an MCP server in simple terms?

An MCP server is a small program that lets an AI app use a tool or read data through a shared standard called the Model Context Protocol. It is how an AI goes from describing an action to actually performing one.

### Do I need to code to use MCP servers?

Usually not. Many servers install with a single command or a short config entry. Some, like the creative tools, also need a plugin or script installed inside the host app, such as Blender or Ableton.

### Are MCP servers safe?

They can be, if you vet them. Local servers can run code on your machine, and tool descriptions can carry hidden instructions. Use maintained projects, read the permissions, and keep backups of anything the AI can edit.

### What is the difference between MCP and an API?

An API is an app’s own interface for developers. MCP is a standard way for an AI to discover and call tools. Many MCP servers simply wrap an existing API or scripting layer.

### How many MCP servers are there?

Estimates differ by directory, but roundups in 2026 put public servers past 10,000. Many are weekend projects, so quality and maintenance vary a lot.

## The Takeaway

MCP is becoming more interesting as developers connect AI to applications beyond the usual chatbots and productivity tools.

These ten projects show what is already possible, from controlling a 3D editor to working with circuit boards and even older computers.

You don’t need to try all ten. Pick one that fits your interests, test it in a separate environment, and explore what it can actually do.

Have you tried any of these MCP servers, or found another one worth exploring?

Share your experience in the comments. I’d love to know what you’re building with MCP.

If you enjoy practical discoveries about AI, coding, and developer tools, **follow me on Medium**. I share useful tools, experiments, and ideas that can help you stay ahead in the rapidly changing world of technology.

**Also read:-** [I Found 10 Free Developer Tools That Are Better Than Paid Alternatives](https://python.plainenglish.io/i-found-10-free-developer-tools-that-are-better-than-paid-alternatives-21cd4ddb7d57?sharedUserId=buyfreecourse7)

[Anthropic Will Lose the AI Race: 10 Reasons Why](https://ai.plainenglish.io/anthropic-will-lose-the-ai-race-10-reasons-why-606f496898a5?sharedUserId=atharvjaiswal56)

[Data Science Is Changing. Learn These 7 Skills Before 2027](https://medium.com/data-science-collective/data-science-is-changing-learn-these-7-skills-before-2027-0b4759ea45b5?sharedUserId=atharvjaiswal56)

[Anthropic’s Claude Has a Hidden Superpower Most People Never Use](https://pub.towardsai.net/anthropics-claude-has-a-hidden-superpower-most-people-never-use-8d68e85d92fd?sharedUserId=atharvjaiswal5789)