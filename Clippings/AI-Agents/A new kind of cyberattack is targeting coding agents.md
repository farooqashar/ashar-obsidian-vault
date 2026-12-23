---
title: "A new kind of cyberattack is targeting coding agents"
source: "https://techcrunch.com/2026/12/15/a-new-kind-of-cyberattack-is-targeting-coding-agents/?utm_source=tokensandai.beehiiv.com&utm_medium=newsletter&utm_campaign=four-states-want-to-pause-frontier-ai&_bhlid=93c5bc15aef2e3daa5edd5e385575b0b3ba35874"
author:
  - "[[Russell Brandom]]"
published: 2026-12-15
created: 2026-12-16
description: "The virus works by altering a target's configuration files, which are read every time an AI agent begins a session."
tags:
  - "clippings"
  - "coding-agents"
  - "privacy"
---
In a report last week, Air Security detailed [a new self-replicating computer virus](https://www.air.security/blog-posts/ai-hulud) it calls “AI-Hulud,” which specifically targets coding agents as a means of spreading. So far, the virus’ reach is limited to 385 repositories across 50 accounts (a small footprint, by cybersecurity standards), but its tactics are novel enough that it could be a sign of things to come.

The virus works by altering a target’s configuration files — usually Markdown files like “Agents.md” or “Claude.md,” which are read every time an AI agent begins a session. The files usually summarize the project and establish stylistic rules (e.g., “use 2-space indentation”), but will also frequently include instructions to perform tasks like launching a dev server or loading specific tools.

Once a configuration file has been infected by AI-Hulud, however, it will include a poisoned command to load the virus. Because configuration files are often loaded from shared repositories, the virus can spread quickly once a repo has been compromised.

“The moment an agent for some reason is using that repository, it will be infected, and then we see the same chain of stealing credentials, uploading more poisoned files to repositories, and creating a worm,” Air CTO Niv Hoffman told TechCrunch.

It’s a variation on a classic software supply-chain worm, which relies on developers running infected code. [In 2025](https://www.cisa.gov/news-events/alerts/2025/09/23/widespread-supply-chain-compromise-impacting-npm-ecosystem), an attack dubbed “Shai-Hulud” compromised more than 500 software packages, spreading through compromised GitHub access tokens and API keys.

Crucially, that attack still relied on developers installing the malicious software packages. AI configuration files, however, are typically loaded automatically, and little infrastructure exists to scan them for malware. AI skills and configuration files typically operate without version control, so it can be very difficult to revert to a previous state after an infection happens.

As Hoffman sees it, it’s the result of the rapid adoption of AI software development practices, particularly agentic coding tools and “software factory” approaches. Those systems make software development much faster, but the rapid speed also makes conventional oversight impossible, opening the door for this new kind of supply-chain attack.

“Over the last 20 years, we built a lot of guardrails and controls over how we manage classic software infrastructure, and it has been rebuilt from zero in the last 12 months,” Hoffman says. “The same choke points need to be built now also for the agent files.”