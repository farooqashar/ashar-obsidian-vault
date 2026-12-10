---
title: "Weave Router: Open-Source LLM Router for Coding Agents"
source: "https://weaveos.com/products/router"
author:
published:
created: 2026-12-03
description: "Weave Router is an open-source LLM router for Claude Code, Codex, and other coding agents. It routes each request to the cheapest model that clears your quality bar."
tags:
  - "clippings"
  - "llm-providers"
  - "coding-agents"
---
## Trained on 10× the sessions of 1.0.

A brand new session analysis model.

Cost and time are per trial. Quality is pass@2: a task counts if either of two attempts passed. Router and Astra are paired. Charts share a scale within each metric. OpenRouter Auto reports a separate historical Auto Beta run within three days on the same tasks and graders. OpenRouter has since replaced that policy.

View benchmark results as a table
- **Terminal-Bench 4.0 · Terminal workflows.** Compared with Astra, Router cost 48% less and ran 2.2× as fast per trial. It solved 62.1% of tasks in at least one of two attempts. Astra solved 60.6%. Router solved one more task out of 66.
- **SWE-Atlas · Codebase QnA.** Compared with Astra, Router cost 54% less and ran 2.5× as fast per trial. It solved 62.1% of tasks in at least one of two attempts. Astra solved 66.1%. Router solved five fewer tasks out of 124.

Benchmark results by model

| Benchmark | Model | Cost per trial | Mean time per trial | Tasks solved · pass@2 |
| --- | --- | --- | --- | --- |
| Terminal-Bench 4.0 · 66 tasks | Weave Router | $5.22 | 20.5 min | 62.1% |
| Terminal-Bench 4.0 · 66 tasks | GPT-6 Astra | $10.03 | 44.1 min | 60.6% |
| Terminal-Bench 4.0 · 66 tasks | OpenRouter Auto | $5.52 | 36.0 min | 25.0% |
| SWE-Atlas · 124 tasks | Weave Router | $2.31 | 6.8 min | 62.1% |
| SWE-Atlas · 124 tasks | GPT-6 Astra | $5.04 | 16.7 min | 66.1% |
| SWE-Atlas · 124 tasks | OpenRouter Auto | $1.49 | 5.7 min | 54.0% |

Try Weave Code Max free for your first month with $10 in credits for $50 in usage, then pay $10/month.

[Explore Code Max](https://weaveos.com/products/router/max)

## How production token savings are measured

Review the supporting evidence and details

Weave’s [published production results](https://weaveos.com/blog/introducing-weave-router-2-0) report 40% average token-spend savings with Router. This historical aggregate describes the production usage observed; evaluate your own workload against a fixed comparison model.

In production, Router reporting estimates savings against a fixed comparison model you choose. It adjusts for each harness's token-work ratio, cache effects and task success where that signal exists. Subscription-served requests carry no per-request API charge and show no dollar savings, and ineligible or unmeasured calls are reported at zero. Data can be [exported](https://docs.weaveos.com/router/analytics-export) for finance review.

Read the [savings methodology](https://docs.weaveos.com/router/reporting) before comparing the report with your invoice.

## Four decisions behind each coding request.

[From the blog Weave Router 2.0: Astra quality at half the cost](https://weaveos.com/blog/introducing-weave-router-2-0 "Weave Router 2.0: Astra quality at half the cost")

- ### How hard is this turn?

	A complexity classifier trained on 10× the sessions of 1.0 scores it in single-digit milliseconds.
- ### Will switching cost more than it saves?

	Cache-aware. It only routes down when the saving beats the cost of rebuilding the cache.
- ### Is the cheap model actually finishing?

	An escalation classifier watches the task. Stall, loop, or miss → back to a frontier model.
- ### How is usage funded?

	Uses each provider key’s Before plans or After plans funding priority.

Easy prompt · Oct 29 $9.26 less

push and post replies

Sent to

Claude Opus 5.5

$10.80

Router

Claude Haiku 5.5

$1.54

One example turn, not a benchmark. Benchmark results are above.

Integration

## Your tools stay the same.

Configure your coding client to send requests through Router. Add the provider keys you want to use.

```
npx @weave-os/router
```

Installers are available for Claude Code, Codex, Copilot CLI, OpenCode and Pi. Cursor uses manual configuration. In Claude Code 2.1.242 and later, Weave Auto appears in the native model picker, so engineers keep their workflow. Setup for each client, including the separate local flow for Claude Desktop, is in the [Router documentation](https://docs.weaveos.com/router/overview).

- claude code
- codex
- cursor

Weave Router

- Claude
- GPT
- DeepSeek
- GLM
- Gemini

Models

## The Weave model pool.

Every turn goes to the cheapest model in the pool that clears your quality bar.

- ### Claude
- ### GPT
- ### DeepSeek
- ### GLM
- ### Gemini

## Compare coding routers

[All comparisons](https://weaveos.com/compare)

- [Weave Router vs Cognition Adaptive](https://weaveos.com/compare/weave-router-vs-cognition)
- [Weave Router vs LiteLLM](https://weaveos.com/compare/weave-router-vs-litellm)
- [Weave Router vs Not Diamond](https://weaveos.com/compare/weave-router-vs-notdiamond)
- [Weave Router vs Ramp Router for coding agents](https://weaveos.com/compare/weave-router-vs-ramp)
- [Weave Code Max vs OpenCode Go](https://weaveos.com/compare/weave-router-vs-opencode-go)
- [Weave Router vs OpenRouter](https://weaveos.com/compare/weave-router-vs-openrouter)
- [Weave Router vs Martian](https://weaveos.com/compare/weave-router-vs-martian)
- [Weave Router vs Nadir](https://weaveos.com/compare/weave-router-vs-nadir)

## Managed coding routing or a self-hosted gateway

Review the supporting evidence and details

This comparison is Weave’s, based on LiteLLM’s public product page as of November 2026. LiteLLM is an open-source AI gateway and proxy for platform teams.

LiteLLM also documents classifiers, cache-aware switching, escalation and subscription support. Weave's addition is an operated coding policy and client setup. Teams can adopt that combination without building and maintaining the gateway themselves. Its savings report uses your chosen comparison model with cache and task-success adjustments, which gives an engineering leader a coding-specific baseline. The two can coexist, with LiteLLM governing application traffic and Router serving coding clients.

| Need | Better starting point | Reason |
| --- | --- | --- |
| One gateway for all internal LLM applications | LiteLLM | Provider coverage, budgets, rate limits and caching for traffic your services generate |
| Lower model cost for Claude Code, Codex or Copilot CLI sessions | Weave Router | Per-request selection with cache-switch and escalation built for coding sessions |
| Self-hosted gateway on your own infrastructure | LiteLLM, or the open-source Weave Router release | LiteLLM is self-hosted by design; Router's public release runs a different policy from managed Router |
| Connect routing spend to merged code and review | Weave Router with Weave analytics | Token Intelligence relates AI spend to estimated expert-effort output |

## Find your Router plan.

Choose a coding subscription or deploy Router in your own infrastructure.

### Code Max

Perfect for indie developers.

A coding subscription with intelligent routing across open-source models only.

$10/month

[Explore Code Max](https://weaveos.com/products/router/max)

### Enterprise

For teams that need Router in their own infrastructure.

Run intelligent model routing on-prem with hands-on deployment support.

Custom

[Request pricing](https://weaveos.com/demo)

## Funding, fees and self-hosting

How do the included allowances work?

Router plans are billed per seat and separately from Weave’s analytics platform plans. Included allowances belong to each seat and apply across six-hour, weekly and monthly windows. They are not pooled or transferable credits.

Code Max is free for the first month with $10 in credits for $50 in usage, then costs $10/month.

How are provider keys funded?

Bring-your-own-key (BYOK) funding follows each provider key’s **Before plans** or **After plans** setting; it is not always the last funding source.

Code Max keeps its open-source model restriction under every funding source.

What fees apply to credits and BYOK requests?

Purchased credits form a shared organization balance, and top-ups add 5.5% with a $0.80 minimum. BYOK requests carry a 5% platform fee drawn from the Weave credit balance. Enabling paid fallback does not authorize automatic recharge. The full rules are in [Router billing](https://docs.weaveos.com/router/billing).

Does installing Router also enable session analytics?

Router is independent from the Weave telemetry plugin. Router changes which model serves a request; the plugin captures sessions for Weave's analytics, cost and AI Skills reports. Installing Router does not turn on session analytics, and analytics customers do not need Router.

How does the open-source release differ from managed Router?

The public [weave-os/router](https://github.com/weave-os/router) repository is Apache-2.0 licensed from router-v0.2.24 onward; earlier releases keep their original licenses. The public build ships a frozen HMM routing policy that uses Google's embedding API by default. That policy differs from the one behind the managed service, so test self-hosted results on your own workload instead of assuming the managed figures carry over.