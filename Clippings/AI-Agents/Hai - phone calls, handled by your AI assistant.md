---
title: "Hai: phone calls, handled by your AI assistant"
source: "https://haicall.in/?ref=producthunt&utm_source=producthunt"
author:
published:
created: 2026-11-29
description: "Ask your AI assistant (Muse, ChatGPT dots, Grok Bot, Claude or Gemini) and Hai makes the phone call for you, in Japanese or the local language, then tells you how it went."
tags:
  - "clippings"
  - "agent-infra"
  - "startups"
---
## Hai はい! makes your phone calls, right from your AI assistant.

Your AI assistant already knows what you need to say. Hai picks up the phone, calls the restaurant, clinic or salon in natural language, and tells you how it went, right in your chat.

[Get started](#how)

Your assistant shows you the plan first. Nothing is dialled until you say yes.

## Set it up in two steps

Both in your AI assistant. Nothing to install. Hai is in testing, so new accounts are approved by hand; until yours is, your assistant will say you’re on the waitlist.

1

### Connect your assistant

Which assistant do you use?

#### Muse

Send Muse this message, then tap **Sign in** when it replies and choose your Google account. That’s your Hai account.

Hi Muse! Please add Hai, so you can make phone calls for me.

\+ the setup details Muse needs: the server address and how to sign in

[Open Muse](https://muse.ai/)

See the whole message
```js
Hi Muse! Please add Hai, so you can make phone calls for me. Here are the details you need:
Add a custom MCP connector called Hai.
Server URL: https://haicall.in/mcp
Sign-in: OAuth, client ID "muse", no client secret.
Registration URL: https://haicall.in/oauth/register
When it's added, open the sign-in so I can choose my Google account.
```

It’s just the setup information Muse needs. Safe to send.

Muse asked you to type a client ID?

Some Muse screens ask for these details. Copy each one into the box with the same name.

Server URL`https://haicall.in/mcp`

Client ID`muse`

Client secret *Leave it empty*

Registration URL`https://haicall.in/oauth/register`

#### ChatGPT dots

**Before you start:** You’ll need ChatGPT Pro or Business. Dots aren’t available in the EEA, the UK or Switzerland yet.

1. Open ChatGPT, go to **Settings → Apps & Connectors → Advanced settings** and turn on **Developer mode**.[Open ChatGPT](https://chatgpt.com/)
2. Back in **Apps & Connectors**, choose **Create** and name it **Hai**.
3. Paste this as the server URL, and choose **OAuth** for authentication.

	Server URL`https://haicall.in/mcp`Copy
4. Choose **Connect**, then choose your Google account.
5. Tell your dot it can use **Hai** to make phone calls for you.

Dots use the apps you add to ChatGPT. Custom connectors in dots are new, so these screens may look a little different.

#### Grok Bot

Send Grok Bot this message, then tap **Sign in** when it replies and choose your Google account. That’s your Hai account.

Hi Grok! Please add Hai, so you can make phone calls for me.

\+ the setup details Grok Bot needs: the server address and how to sign in

[Open Grok Bot](https://x.ai/bot)

See the whole message
```js
Hi Grok! Please add Hai, so you can make phone calls for me. Here are the details you need:
Add a custom MCP server called Hai.
Server URL: https://haicall.in/mcp
Sign-in: OAuth. It registers itself, so no client ID or secret is needed.
Registration URL: https://haicall.in/oauth/register
When it's added, open the sign-in so I can choose my Google account.
```

It’s just the setup information Grok Bot needs. Safe to send.

On a team plan, your admin may need to allow Hai under **Plugins & MCPs** first.

#### Claude

1. Open Claude’s **Settings → Connectors** on the web or the desktop app, and choose **Add custom connector**.[Open Claude](https://claude.ai/settings/connectors)
2. Name it **Hai**, paste this as the server URL, and choose **Add**.

	Server URL`https://haicall.in/mcp`Copy
3. Choose **Connect**, then choose your Google account.

Once it’s added, Hai works in Claude’s phone app too.

Using Claude Code?

Run this in a terminal instead:

Claude Code`claude mcp add --transport http hai https://haicall.in/mcp`

#### Gemini

1. Open Gemini on the web, go to **Settings → Connected apps** and add a custom app.[Open Gemini](https://gemini.google.com/)
2. Name it **Hai** and paste this as the server URL.

	Server URL`https://haicall.in/mcp`Copy
3. Approve the connection, then choose your Google account.

Custom apps are new in Gemini, so these screens may look a little different. Once it’s added, Hai works in the Gemini app too.

Using another assistant?

Any app that takes a custom MCP server can use the server address above. It signs in with OAuth by itself; if it only takes a token, make one under **Advanced** once you’ve signed in.

2

### Ask for your first call

Just ask your assistant in your own words. The first time, it asks two quick questions: how the assistant introduces itself, and a phone number it may give out.

“Call Sushi Ko and book a table for two this Friday at 7pm.”

“Call my dentist and move my appointment to any afternoon next week.”

## Polite on every call

- **Your yes first** It waits for you to approve the plan before it dials.
- **No pretending** It calls as your assistant, never as you or as a person, and says it’s an AI: at the start, or when asked if you prefer.
- **No surprises** It never buys anything, agrees to a charge or gives out card details. Unless you change it, it never gives out your address.