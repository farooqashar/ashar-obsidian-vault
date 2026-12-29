---
title: "Apify: Marketplace of ready-to-run tools for AI"
source: "https://apify.com/"
author:
published:
created: 2026-12-25
description: "Thousands of tools to automate your business. Get real-time web data, track competitors, generate leads, and integrate your apps and AI agents."
tags:
  - "clippings"
  - "scraping-data"
  - "agent-infra"
---
On Business or Enterprise plans, your admin may need to allow MCP plugins first.

1. ### 1Add Apify

	Claude.ai opens with Apify filled in. Click Add.

	In Claude Desktop, click Add custom connector and paste the copied URL.

	Can’t use custom connectors? Try the [verified Apify connector](https://claude.ai/directory/6ff8e4c0-eeb2-42ef-a08c-c72f838a9fde) (it finds Actors but can’t run them) or ask your admin.

	In a terminal? [See the Claude Code CLI steps](#ai-app-setup-tab-claude-code).

	Next to Apify, click Connect. Sign in to Apify and click Allow access.

	In a chat, click +, open Connectors, and turn on Apify.
2. ### 2Connect
3. ### 3Turn it on

1. ### 1Add Apify

	Click Open in Claude Code and send the prompt, or run the command below in your terminal. The plugin connects Apify and adds skills for scraping and building Actors.

	```bash
	claude plugin marketplace add apify/apify-claude-code-plugin && claude plugin install apify@apify
	```

	Start Claude Code, or run `/reload-plugins` if it’s open. Run `/mcp`, select plugin:apify:apify, choose Authenticate and sign in to Apify. Ask it anything.
2. ### 2Sign in

1. ### 1Open Plugins

	On chatgpt.com, open Plugins, click +, then Add custom MCP server.

	[Open ChatGPT](https://chatgpt.com/)

	Name it Apify, paste this link as the Server URL, and keep OAuth. Tick I understand and want to continue, then click Create as a plugin. Click Continue to Apify, sign in, and click Allow access.

	`https://mcp.apify.com`

	Install the plugin. In a new chat, type @ and pick Apify.
2. ### 2Add Apify
3. ### 3Install and use it

1. ### 1Add Apify to your AI app

	Add a custom connector or MCP server and paste this link.

	`https://mcp.apify.com`

	Sign in or create a free account. Click Allow access. Ask it anything.
2. ### 2Sign in to Apify

Claude

Customize

Connectors

Connectors

+

Play all steps

[![Thousands of pre-built Actors](https://apify.com/img/homepage/marketplace-dark.svg)](https://apify.com/store) [![Build and deploy your own](https://apify.com/img/homepage/platform-dark.svg)](https://apify.com/actors) [![Or we can build it for you](https://apify.com/img/homepage/professional-services-dark.svg)](https://apify.com/professional-services)

JavaScript

Python

```javascript
1import { PuppeteerCrawler, Dataset } from "crawlee";

3const crawler = new PuppeteerCrawler({
4  async requestHandler({ request, page, enqueueLinks }) {
5    await Dataset.pushData({
6      url: request.url,
7      title: await page.title(),
8    });
9    await enqueueLinks();
10  },
11});

13await crawler.run(["https://crawlee.dev"]);
```