---
title: "boat: Cheapest, Most Powerful Sandboxes for Agents"
source: "https://boat.dev/"
author:
  - "[[boat]]"
published:
created: 2026-12-07
description: "Persistent Linux VMs for AI agents with SSH, Docker, and fast fork. Billed per second, free when stopped. 7-day free trial, then from $20/mo."
tags:
  - "clippings"
  - "agent-infra"
  - "containers"
---
## Full VMs in the cloud

Run docker, systemd, databases, cron inside. Feels like a true dev machine.

## Integrated desktop and browser

To open your web applications, games, 3d scenes, IDE and more.

## Run agents inside, from outside

Prompt, observe and wrap any harness running in the sandbox, from the outside, with our CLI, API or SDKs.

## Get a VM in seconds, scale with your plan

Run it, stop it, resume it. VM time bills only while it runs.

Step 1 of 3

$ boat new

your VMs

Nothing is running yet: nothing billed

…and many more: fork, saved snapshots, port forwarding, webhooks, API keys, secrets, teams, auto-stop. See the [API](https://docs.boat.dev/api/v1) and [SDKs](https://docs.boat.dev/sdks/overview).

## Competitive CPU speed

V8 Web Tooling Benchmark on a 4 vCPU / 8 GB sandbox, in StarSling’s run of 3 October 2026 (run 37073680030). boat: 28.06 runs per second, second fastest.

[StarSling results](https://github.com/starslingdev/hpc-sandbox-benchmarks/blob/297198a96ee827df5edcd918bd37b949526cfe20/LEADERBOARD.md)

1. Brezel30.06/s30.06 runs per second
2. boat28.06/s28.06 runs per second
3. Namespace24.90/s24.9 runs per second
4. Daytona VM21.52/s21.52 runs per second
5. microsandbox21.34/s21.34 runs per second
6. Novita20.16/s20.16 runs per second
7. Blaxel18.03/s18.03 runs per second
8. Modal VM15.48/s15.48 runs per second
9. Vercel Sandbox12.66/s12.66 runs per second
10. Modal gVisor12.60/s12.6 runs per second
11. E2B11.08/s11.08 runs per second
12. Freestyle10.22/s10.22 runs per second
13. Runloop8.93/s8.93 runs per second
How each provider ran
1. boat: every boat sandbox in this run ran on an AMD Ryzen 9 9950X host. The fleet also has AMD Ryzen 7 9700X hosts, which this run did not measure, and boat does not promise a CPU model.
2. Brezel: Firecracker microVM; no list price checked.
3. Namespace: container on Firecracker; no list price checked here.
4. Daytona VM: VM class. The default container class has no result in this run.
5. microsandbox: Microsandbox Cloud, libkrun microVM; no list price checked here.
6. Blaxel: Firecracker microVM. Blaxel bills active time only.
7. Modal VM: runtime="vm", priced as the measured sandbox: StarSling ran Modal with cpu=4 and the sandbox saw 4 CPUs (PR #121), which bills 4 Modal cores, $0.76/h. At Modal's own 1 core = 2 vCPU, a 4 vCPU size is 2 cores, $0.48/h, and shows 2 CPUs.
8. Vercel Sandbox: Firecracker microVM. Vercel bills busy CPU only.
9. Modal gVisor: default gVisor runtime, priced as the measured sandbox: StarSling ran Modal with cpu=4 and the sandbox saw 4 CPUs (PR #121), which bills 4 Modal cores, $0.76/h. At Modal's own 1 core = 2 vCPU, a 4 vCPU size is 2 cores, $0.48/h, and shows 2 CPUs.
10. Providers ran on different hardware in different regions. Higher is faster.

## Competitive Pricing

Plan from $20/mo, 7-day free trial

Session

Peak VMs at once

CPU busy

Per VM

$20 / month1,000 × 30 min × $0.018/h = $9.00 · $20 plan minimum

- boat$20/mo
- Cloudflare$67/mo+$47/mo vs boat
- Modal$80/mo+$60/mo vs boat
- Daytona$104/mo+$84/mo vs boat
- Vercel$106/mo+$86/mo vs boat
- Blaxel$149/mo+$129/mo vs boat
- Railway$186/mo+$166/mo vs boat
- CodeSandbox$216/mo+$196/mo vs boat
- E2B$227/mo+$207/mo vs boat
- Tensorlake$250/mo+$230/mo vs boat
- Runloop$296/mo+$276/mo vs boat
- Freestyle$482/mo+$462/mo vs boat

Plan limits and included

- $20 plan = $20 of VM time for that month. It does not carry over.
- 100 to 2,400 concurrent sandboxes, by plan.
- 200 to 8,640 starts a day included, by plan.

Overage, paid from your wallet

- VM time: $0.036 an hour for a default sandbox, billed per second.
- Saved snapshots: $0.0448 a day each.
- Starts above the included: $0.03 up to 1.5x, $0.05 up to 2x, $0.07 up to 6x. A start fails with 429 above 3 times the included starts per minute, or 6 times per hour or per day.

[See all plans](https://boat.dev/pricing) [Pricing docs](https://docs.boat.dev/pricing) [More use cases & features on Battleships](https://battleships.dev/)

boat sandbox

| size | vCPU | RAM | disk | $/hour | $/month |
| --- | --- | --- | --- | --- | --- |
| small | 2 | 4 GB | $0.018 |  |  |
| default | 4 | 8 GB | $0.036 |  |  |
| large | 8 | 16 GB | $0.072 |  |  |
| xlarge | 16 | 32 GB | $0.200 |  |  |

per second · large $100+ · xlarge $250+

> “Boat unblocked my agents so hard that I’m burning through my Claude accounts 4x faster. I couldn’t be happier.”

[Theo Browne](https://t3.gg/) [t3.gg](https://t3.gg/)