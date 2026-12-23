---
title: "Docker Sandboxes Now Come with Built-in Inference"
source: "https://www.docker.com/blog/docker-sandboxes-built-in-inference/?utm_campaign=cloud_sbx_inf&utm_content=blog&utm_medium=email&utm_source=marketo"
author:
published: 2026-12-17
created: 2026-12-17
description: "Developers can now directly access leading open-weight models with no API keys to configure and no external inference accounts to manage."
tags:
  - "clippings"
  - "containers"
  - "agent-infra"
---
***The models your agents need, right where they already work***

*Docker Sandboxes continue to evolve. Beginning today, developers can now access leading open-weight models directly inside Docker Sandboxes with no API keys to configure and no external inference accounts to manage. Plus, Docker is introducing a new plan that brings everything sandboxes offer together for just $20 per month.*

With each passing day, the jobs we ask our agents to take on get bigger, run longer, and involve less human intervention. As you’ve heard us say (and will continue to hear us say), agents aren’t workloads; they’re actors, and actors make decisions: about what to run, what to access, and what to change.

To succeed in the agentic era, we need to give agents the autonomy they need without giving them access and control they don’t. At its core, that means giving them three things:

- a secure, isolated environment
- unlimited capacity, extensible to the cloud
- access to intelligent models

Before today, Docker Sandboxes directly provided two out of the three: an isolated microVM environment so you can run agents without exposing your host machine, files, or secrets, plus the ability, via [cloud sandboxes](https://www.docker.com/blog/introducing-cloud-sandboxes-start-on-your-laptop-finish-in-the-cloud/), to extend that same environment onto Docker-managed compute for longer-running tasks ideally kept in the background.

Today, we’ve added the third pillar. **Docker Sandboxes now include built-in inference**, giving you direct access to the following leading open-weight models (with more to follow in the coming months):

- **GLM 5.3**
- **GLM 5.3 Flash**
- **Kimi K3.1 Pro**
- **DeepSeek 4.1 Flash**

That means you no longer need external API keys or separate inference provider accounts to work with these open-weight models, enabling you to more easily pair them with the agents you already use, like Claude Code, Codex, Hermes, and OpenCode, or any agents you create yourself with [custom sandbox kits](https://github.com/docker/sandbox-kit-spec). Your agent’s model requests are automatically routed through Docker, across both local and cloud environments, with zero data retention or logging that lives longer than your sandbox.

Prefer to work with frontier models? We’ve still got you covered. Simply bring your API key and use your favorite model. Docker’s new built-in inference is an option, not a requirement. Think of it as batteries included, but swappable.

Built-in inference is available as an opt-in, prepaid feature, with transparent per-token pricing for each model. You can add additional credit as needed for longer-running jobs, or enable automatic top-ups so your agents never stop. Compute remains separately metered by the second, so you’re in control of how much you spend and you only pay for what you use.

## Introducing sbx+: $20 a month, everything Docker Sandboxes offers

At Docker, we understand that making a product easy to consume is every bit as important as making it easy to use. That’s why, in addition to adding built-in inference, we’re also today introducing **sbx+**, a new **$20/month plan** that includes a secure environment for your agents to run, capacity for long-running jobs, and easy access to intelligent models.

The new **sbx+** plan includes:

- **One cloud sandbox, available 24/7.** Your always-available home for background agents. Close your laptop, and your agents still keep working.
- **$30 worth of inference every single month.** $30 worth of inference is what you get. $20 is what you pay (for everything Docker Sandboxes have to offer). The console shows how much you’ve used, and your $30 of inference resets each month. When it runs out, inference pauses until the reset, unless you add credits or turn on auto top-up. You never spend more than you choose to.
- **A $250 compute credit, redeemable through the end of January 2027 and usable for six months after redemption.** For a limited time, get a substantial credit to use for compute: more sandboxes, bigger environments, and parallel runs. Extra sandboxes run at the standard $0.07 per vCPU-hour.
- **No long-term commitment.** Month to month, at a limited-time price.

If you’re not quite ready for everything that comes with sbx+, Docker’s pay-as-you-go plan – which we’re now calling **“sbx flex”** — remains an option. Not every developer needs a sandbox running all month. With sbx flex, you can get started for free and pay as you go. The plan gets you going with a $50 compute credit, after which you pay just $0.07 per vCPU-hour. Inference is priced per token.

Docker believes in empowering developers to take a hybrid, “remocal” approach to agent-driven development. So whether you’re on **sbx+** or **sbx flex,** compute costs apply only to cloud sandboxes. Docker’s local sandboxes remain free.

## One trusted environment, from laptop to cloud

Docker Sandboxes already provided the foundation for you to securely contain autonomous agents, starting on your laptop and scaling into the cloud. Built-in inference is the next step in the evolution. An isolated place for agents to work, the compute to power them, and the models that drive intelligence, all now available within Docker’s trusted runtime.

And there’s a lot more to come early in the new year, so keep an eye out for upcoming announcements as we add more new features and capabilities. In the meantime, [give Docker Sandboxes a try](https://www.docker.com/products/docker-sandboxes/) today and tell us what you think.