---
title: "Upstash: Serverless Data Platform - Redis, Vector, Search"
source: "https://upstash.com/"
author:
published:
created: 2026-12-24
description: "Serverless Redis, Vector and Search databases with low latency and pay-as-you-go pricing. Upstash is the data platform for modern and AI applications — create a Redis database in seconds."
tags:
  - "clippings"
  - "databases"
  - "saas-products"
---
## Serverless Data Platform

One platform for all your data needs

[Start for Free](https://console.upstash.com/)

## Serverless Redis in the cloud with low latency and durable storage

### Highly Available, Infinitely Scalable

- 99.99% uptime SLA with Prod Pack
- Automatic scaling to meet your demands
- No server management required

### Global Low Latency

- Lightning-fast response times worldwide
- Multi-region replication options
- Optimize for your users, wherever they are

### Persistent Redis, In-Memory Speed

- In-memory speed with disk-like persistence
- Data safety without sacrificing performance
- Automatic backups

```js
import { Redis } from "@upstash/redis";

const redis = Redis.fromEnv();

const item = await redis.get("item:123");

if (item) {
  return item;
}
```

## Upstash Serverless Data Platform — products

### Vector: Serverless Vector database for high-performance search at scale

#### Massive Scalability

- Handle hundreds of millions of vectors
- Seamless scaling as your data grows
- Maintain performance at any scale

#### Disk-Based Algorithm for Efficiency

- Optimize storage and performance
- Cost-effective solution for large datasets
- Balance between speed and resource usage

#### Powerful Metadata Store with SQL Support

- Rich querying capabilities with familiar SQL syntax
- Easily combine vector similarity search with metadata filtering
- Flexible data organization and retrieval

Learn more in the [Vector documentation](https://upstash.com/docs/vector).

### QStash: Serverless messaging and scheduling via HTTP

#### Serverless Messaging

- Effortless communication between serverless functions
- Decouple your microservices architecture
- Scale your messaging infrastructure without limits

#### Scheduled Tasks with CRON

- Easily set up recurring tasks and jobs
- Flexible scheduling with CRON syntax
- Automate your workflows with precision

#### Intelligent Retry Mechanism

- Automatically retry failed tasks
- Ensure task completion in unreliable environments
- Configurable retry policies to suit your needs

Learn more in the [QStash documentation](https://upstash.com/docs/qstash).

### Workflow: Durable, reliable and performant serverless functions

#### Serverless Function Orchestration

- Coordinate complex serverless workflows
- Integrate and manage multiple functions with ease
- Streamline your serverless architecture

#### Eliminate Function Timeouts

- Execute long-running processes without constraints
- No more arbitrary time limits on your operations
- Focus on your logic, not on timing workarounds

#### Automatic Error Recovery

- Built-in resilience for your workflows
- Automatically retry failed steps
- Ensure robust execution even in unpredictable environments

Learn more in the [Workflow documentation](https://upstash.com/docs/workflow).

### Box: Secure cloud containers for AI agents

#### Built for AI Agents

- Secure, isolated cloud containers
- Built-in Claude Code and Codex agents
- Full shell, filesystem, and git access

#### Durable & Persistent

- Infinite lifespan with auto freeze/resume
- Persistent storage across sessions
- Usage-based pricing, pay only when active

#### Scales Seamlessly

- Serverless, no infrastructure to manage
- Scale to hundreds of boxes instantly
- Multi-agent orchestration support

Learn more in the [Box documentation](https://upstash.com/docs/box).

### Blob: Serverless file storage for web developers

#### Global CDN, No Regions

- Every file replicated to a CDN worldwide
- Public buckets get a URL out of the box
- One rate sheet, no cross-region fees

#### Direct Browser Uploads

- Bytes go straight to storage, never through your server
- Multipart uploads with pause, resume and retry
- Fully typesafe SDK and React hooks

#### S3 Compatible, Simple Billing

- Works with the AWS SDK and any S3 tool
- Public or private buckets with signed URLs
- 1 TB of free egress a month on pay as you go

Learn more in the [Blob documentation](https://upstash.com/docs/blob/overall/quickstart).

## Fast Anywhere

400B

### Redis Commands

540M

### QStash Messages

15M

### Workflow Runs

\>99.99%

### Uptime

\* weekly average

Requests12,004

Storage420KB

Cost$0.02

```js
import { Redis } from '@upstash/redis'

const redis = new Redis({
  url: "<UPSTASH_REDIS_REST_URL>",
  token: "<UPSTASH_REDIS_REST_TOKEN>",
})
   
const data = await redis.set("foo", "bar");
```
```js
import { Client } from "@upstash/qstash";

const client = new Client({
  token: "<QSTASH_TOKEN>",
});

const res = await client.publishJSON({
  url: "https://my-api...",
  body: {
    hello: "world",
  },
});
```
```js
import { Index } from "@upstash/vector";

const index = new Index<Metadata>({
  url: "<UPSTASH_VECTOR_REST_URL>",
  token: "<UPSTASH_VECTOR_REST_TOKEN>",
});

await index.upsert([{
  id: 'tokyo',
  data: "Tokyo is the capital of Japan.",
}])
```
```js
import { Search } from "@upstash/search";

const client = new Search({
  url: "<UPSTASH_SEARCH_REST_URL>",
  token: "<UPSTASH_SEARCH_REST_TOKEN>",
});

await client.index("movies").upsert([{
    id: "star-wars",
    content: { title: "Star Wars is a sci-fi space opera." },
    metadata: { genre: "sci-fi", category: "classic" }
}]);
```

### Skills

Packaged instructions covering every Upstash SDK plus the full CLI reference. Your agent loads only the sections it needs. No context bloat, no stale docs.

[Explore Upstash Skills](https://upstash.com/docs/agent-resources/skills)

`$ npx skills add https://github.com/upstash/skills --skill upstash`

Works withClaude CodeOpenAI CodexCursorand more

### MCP Server

Manage and debug your resources straight from your editor: create databases, analyze QStash logs, retry failed workflow runs. Read-only API keys supported.

[Set up the Upstash MCP Server](https://upstash.com/docs/agent-resources/mcp)

### CLI

Full resource management from the terminal or CI/CD, with JSON output built for scripting and agents.

`$ npm i -g upstash`

[Explore the Upstash CLI](https://upstash.com/docs/agent-resources/cli)

["At our scale, it's important to use the right tool for the right workload. Upstash lets us power low-latency edge use cases globally, while still keeping our overall architecture simple and cost-effective."](https://upstash.com/customers/supabase)

["We launched and immediately saw significant demand. Upstash was one of those decisions that we made very quickly because it solved real scaling problems without slowing down the team."](https://upstash.com/customers/okara)

["Upstash's global Redis has been a game changer. Low latency, zero downtime, and easy to use across frontend and backend. With brilliant customer service and fast response times, we deliver the best shopping experience."](https://upstash.com/customers/paul-smith)

["Developer experience became significantly better than what we experienced with traditional cloud service providers. The observability improvements alone were game-changing for our small team."](https://upstash.com/customers/openart)

["The Upstash JS SDK is incredibly easy to use – all I needed to do was run npm install, initialize the Redis instance, and start running redis commands – super simple!"](https://upstash.com/customers/dub)

["We chose Upstash specifically because it offers an HTTP interface for Redis, which perfectly suited our needs"](https://upstash.com/customers/zapier)

["Before Upstash we used Redis Cloud. This was not serverless, you had to think about instance size, memory usage etc. which we really don't want to do as it pulls our focus from product engineering, any time spent on operations like this is less time spent on our products and what differentiates Branch."](https://upstash.com/customers/branch)

["The ability to exceed the resident memory of the machine that Upstash has built opens up more possibilities, and allows reading and writing directly to Redis and skipping the middle-man"](https://upstash.com/customers/maker)

["We've been working closely together on improving alerting across their clusters, and it feels less like using a vendor and more like building the future of edge infrastructure together."](https://upstash.com/customers/clickfunnels)

["Since day one we haven't had to worry about traffic peaks. The interface is a pleasure to use and support has been amazing, especially when we hit limits."](https://upstash.com/customers/dropee)