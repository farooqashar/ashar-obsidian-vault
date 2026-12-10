---
title: "The cloud for AI agents"
source: "https://maritime.sh/"
author:
  - "[[Maritime]]"
published:
created: 2026-12-07
description: "The cloud for AI agents: managed hosting for any agent. Deploy it, one per customer, on its own isolated computer with channels, models and security handled, for $1 a month per agent. Virtual machines, Linux and Windows desktops and Android phones when it needs more."
tags:
  - "clippings"
  - "agent-infra"
  - "containers"
---
Companies building on Maritime

## Agents are not web apps.The cloud was not built for them.

- Top: serverless, cut offBelow: your agent, still going

	### They run for hours.

	A serverless function stops after a few minutes. An agent works on a task for as long as the task takes.
- Days pass, it sleepsIts disk stays

	### They remember.

	Files, repos, logins and memory have to be there tomorrow, for every one of your customers.
- Shared container: it spreadsOwn VM: it stays put

	### They act on their own.

	An agent that runs code and real software needs a machine with its own kernel, not a shared container.

## A VM is just 10% of the infrastructure.Maritime runs 100% of what you need to run an agent product.

10% · the VM

90% · everything else

1. Above the waterline

	The VM

	A VM that runs code. Where most sandbox providers stop.
2. Below the waterline

	Custom OS and preinstalled apps

	Windows, Linux and Android images, with your apps installed

	01
3. Sleep and wake

	Cheap when idle, wakes on any trigger

	02
4. Monitoring thousands of agents

	Health checks, logs and live takeover

	03
5. Network access

	Static and residential IPs, private networks

	04
6. Updates and recovery

	Rollouts, rollbacks and auto-repair

	05
7. Usage and billing

	Per-customer metering and spend caps

	06

## You ship the agent.We run everything under it.

1. 1\. message in
2. 2\. your agent wakes
3. 3\. asks a model
4. 4\. answers, sleeps
5. around it: every other customer's agent

You bring

### Your agent.

Its prompt, its tools, its code. Any harness, no rewrite:

- OpenClaw
- Hermes
- Claude Agent SDK
- OpenAI Codex
- Your own Docker image

1. [Its own computerEvery agent gets a Firecracker micro-VM with its own kernel and a disk that keeps its files.](https://maritime.sh/docs/how-it-works)
2. [Sleep and wakeIdle agents sleep. The next message wakes them where they left off, in about a second (0.6 s median).](https://maritime.sh/docs/persistent-sandboxes)
3. [One per customerCreate an agent for each of your users by your own id, with a spend cap on each.](https://maritime.sh/docs/sdk/end-users)
4. [Channels and triggersTelegram, WhatsApp, Slack, email, webhooks and schedules, without a server of your own.](https://maritime.sh/docs/channels)
5. [ModelsEvery major model through one key, a budget per agent, at provider list price.](https://maritime.sh/docs/llm)
6. [Logs, files and terminalSee what each agent did, open its files and step in from the browser.](https://maritime.sh/docs/how-it-works)
7. [SecurityIsolated VMs, internet policies, private networks, US or Germany, HIPAA with a BAA on request.](https://maritime.sh/security)
8. [One API, one billDashboard, CLI, TypeScript and Python SDKs, REST and MCP, on one invoice.](https://maritime.sh/pricing)

## Deploy in one command.From the dashboard, the CLI or the SDK.

## $1 a month per agent.Because most agents are asleep most of the time.

One serverAMD EPYC 7502P · 64 threads · 503 GB

1,107

agents on it

29

awake at once, counted 4 Sep 2026

One 2 GB agent, reachable all month
- Maritime agent box$1
- A small VPS per customer$5 to $10
- A per-hour virtual machine, kept awakeabout $60
[Every provider compared, with sources](https://maritime.sh/compare)

## Built for every kind of agent.And every computer it needs.

atlas · /data

atlas

reports

september.pdftoday

workspace

clients.xlsx08:03

journal.md412 entries

memory

2026-09.md

Ary

online

can you move our 9am?18:03

ok, moving to 10am18:04

done18:05

Type a messageok, moving to 10amdone

mail.google.comcalendar.google.com

signed in as atlas

9:00

10:00

11:00

Sync with Ary

Assistants for every customer. Support, sales and personal assistants, one per customer, on Telegram, WhatsApp, Slack or email. Each sleeps when idle and wakes on the next message.

[Agent Boxes](https://maritime.sh/docs/persistent-sandboxes)

paper.tex

paper.pdf

root@atlas: ~/paper+

$ apt install texlive-latex-base

Get:1 texlive-binaries8.1 MB

Get:2 texlive-base21.4 MB

Get:3 texlive-latex-base1.2 MB

Fetching30.7 MB

Setting up texlive-latex-base...

$ pdflatex paper.tex

Output written on paper.pdf (4 pages).

$ libreoffice paper.pdf

$

paper.pdf · LibreOffice Draw

Snapshot-Restore Scheduling for Persistent Agent Micro-VMs

Ary Shrivastava, Maria Gorskikh, and Brandon Li

September 3, 2026

Abstract

Long-lived software agents spend most of their lifetime idle, yet the conventional deployment keeps a full virtual machine resident for each of them. We study a scheduler that snapshots an idle guest to disk and restores it on the next inbound message, so that a parked agent costs only its storage. We characterise the restore path, show that its latency is dominated by page-cache warm-up rather than by the hypervisor, and give a bound on the expected monthly cost of an agent as a function of its wake rate.

1 Introduction

A persistent agent is a process with a disk, a set of credentials, and a schedule of its own. Unlike a request handler, it has state that outlives any single interaction, which rules out the stateless scaling model of serverless platforms. We model an agent as an alternating sequence of awake and asleep intervals and write a(t) ∈ {0, 1} for its state at time t. The cost over a horizon T is then

C(T) = c<sub>s</sub>ST + c<sub>v</sub> ∫<sub>0</sub><sup>T</sup> a(t) dt(1)

where S is the size of the snapshot on disk and cₛ, cᵥ are the storage and compute prices. For the agents we run the second term is small: a typical agent is awake for eleven minutes a day, and the bound in Section 4 follows from this observation alone.

2 The restore path

We restore a guest in three steps. The memory snapshot is mapped rather than read, so the first instructions execute before the file is resident; the block device is attached as a thin clone of the parked volume; and the network tap is re-created with the address the guest had when it slept.

Research and back-office agents. Install any tool, work through files and hand back a finished report, then let the machine sleep.

[Agent Boxes](https://maritime.sh/docs/persistent-sandboxes) [Linux Desktops](https://maritime.sh/docs/computers)

My Computer

Books 2012

Recycle Bin

Books Desktop 2012 - Enter Bills\_□×

FileEditVendorsBankingReportsHelp

Vendor

Acme Medical Supply

Bill date

10/09/2026

Amount due

1,284.00

Memo

Invoice 4471, Oct

ClearSave & Close

Books Desktop 2012\_□×

iBill saved. 12 of 12 entered.

OK

StartBooks Desktop 20129:41 AM

Computer-use agents. A desktop with a screen for apps with no API: a browser behind a login, or the Windows app your customer runs.

[Linux Desktops](https://maritime.sh/docs/computers) [Windows Desktops](https://maritime.sh/docs/windows-desktops)

9:41

Loadboard

3 loads near Dallas

#8812$1,450

Dallas, TX → Tulsa, OK

257 mi · dry van

#8807$2,180

Austin, TX → Memphis, TN

650 mi · dry van

#8794$1,320

Houston, TX → Mobile, AL

472 mi · dry van

‹ Loads

Load #8812

Accepted · pickup 2:00 PM

PickupDallas, TX

DropTulsa, OK

Rate$1,450

Equipment53' dry van

Weight38,000 lb

Accept load

›open Loadboard app

›tap load 8812, Dallas to Tulsa

›accept at $1,450

✓booked, dispatcher notified

Mobile agents. A phone in the cloud for apps that only exist on mobile, with a person able to take over by link.

[Android Phones](https://maritime.sh/docs/phones)

train.py

model.py

data.py

1

2

3

4

5

6

7

8

9

10

11

12

13

import torch

from tqdm import tqdm

from model import Net

from data import loader

net = Net().to("cuda")

opt = torch.optim.Adam(net.parameters(), lr=3e-4)

for epoch in range(5):

bar = tqdm(loader, desc=f"Epoch {epoch + 1}/5")

for x, y in bar:

loss = net.step(x, y)

opt.step()

bar.set\_postfix(loss=f"{loss:.2f}")

torch.save(net.state\_dict(), "workspace/model.pt")

TERMINALPROBLEMSOUTPUT

$ python train.py

Coding agents. Run generated code in a throwaway virtual machine, and keep the repo in a workspace that is still there next week.

[Virtual machines](https://maritime.sh/docs/ephemeral-sandboxes) [Agent Boxes](https://maritime.sh/docs/persistent-sandboxes)

notes.md

report.pdf

root@atlas: ~+

$ node server.js

listening on:8080

$

notes.md

report.pdf

root@atlas: ~+

$ node server.js

listening on:8080

$

notes.md

report.pdf

root@atlas: ~+

$./backup.sh

synced 1.2 GB to s3

$

notes.md

report.pdf

root@atlas: ~+

$ pdflatex paper.tex

Output written on paper.pdf.

$

notes.md

report.pdf

root@atlas: ~+

$ python ingest.py

48,000 rows written

$

notes.md

report.pdf

root@atlas: ~+

$ node server.js

listening on:8080

$

notes.md

report.pdf

root@atlas: ~+

$./backup.sh

synced 1.2 GB to s3

$

notes.md

report.pdf

root@atlas: ~+

$ pdflatex paper.tex

Output written on paper.pdf.

$

notes.md

report.pdf

root@atlas: ~+

$ python ingest.py

48,000 rows written

$

notes.md

report.pdf

root@atlas: ~+

$ node server.js

listening on:8080

$

Evals and RL. Fan one command out to hundreds of virtual machines, let some fail safely, and collect every exit code and output.

[Swarms](https://maritime.sh/docs/swarms)

[Solutions by industry](https://maritime.sh/solutions)

## When your agent needs more.Virtual machines, desktops and phones, on the same API and bill.

- ### Agent Boxes

	A workspace that keeps its files, sleeps when idle and wakes in about a second.

	$1 / month per 2 GB [Read the docs](https://maritime.sh/docs/persistent-sandboxes)
- ### Virtual machines

	Run untrusted or generated code once. Deleted with its disk when the task ends.

	From $0.011 / hour awake [Read the docs](https://maritime.sh/docs/ephemeral-sandboxes)
- ### Swarms

	Thousands of virtual machines on one command, on a server rented to you alone, for evals, RL rollouts and batch jobs. On Scale and Dedicated.

	$1 / minute per swarm server [Read the docs](https://maritime.sh/docs/swarms)
- ### Linux Desktops

	A Linux desktop with a screen your agent sees, clicks and types on. A person can take over.

	$0.12 / hour awake [Read the docs](https://maritime.sh/docs/computers)
- ### Windows Desktops

	For the desktop apps that only run on Windows. Windows Server 2022, licence included.

	$0.18 / hour awake [Read the docs](https://maritime.sh/docs/windows-desktops)
- ### Android Phones

	For the apps that only exist on a phone. Install any app as an APK.

	$0.15 / hour awake [Read the docs](https://maritime.sh/docs/phones)

## Add-ons.For any machine.

3 ready

Warm pool

Spare machines, ready in a second.

agent

private

officeERP

Private network

Reach a customer's office systems.

only you

Dedicated host

A whole server, only yours.