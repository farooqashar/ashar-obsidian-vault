---
title: "language version 0.1.77"
source: "https://kobolang.org/"
author:
published:
created: 2026-12-21
description: "Kobo is an AI-conscious, general-purpose programming language for .NET. Explore its consistent syntax, expressive constructs, and getting-started guide."
tags:
  - "clippings"
  - "devops-practice"
---
```
01 module Example/Greetings
02
03 [public]
04 class:Greeting
05 {
06     [public]
07     function:string For(string name)
08     {
09         return "Hello, ${name}!"
10     }
11 }
```

MADE FOR.NET Clear syntax. Expressive code.

A language that feels like a fresh start.

## Try Kobo.

Pick a small console app, explore the syntax, and see the sample output.

SAMPLE OUTPUT Expected output for this example

```
Hello, Kobo!
```

![Kobo — a modern, AI-conscious programming language for .NET. Consistent syntax, expressive and intuitive, full .NET ecosystem, built for human-AI collaboration.](https://kobolang.org/kobo-emerald-banner.png)

## Everything you need.Nothing you don’t.

Kobo brings a consistent, readable syntax to the.NET ecosystem — without leaving its tools, libraries, or runtime behind.

01 / EXPRESSIVE

### Say it simply.

Readable declarations, optional semicolons, path-like namespaces, and compact lambdas keep the focus on the idea.

[Explore the syntax](https://kobolang.org/language-reference#structure)

02 / COMPATIBLE

### Stay in your ecosystem.

Build on the.NET platform with existing libraries and a project setup that includes Kobo source.

[Use Kobo in a project](https://kobolang.org/get-started#buildtools)

03 / COLLABORATIVE

### Made for shared thinking.

Typed AI prompts, callable tools, JSON and YAML values, and workspace-wide completion bring new ideas into everyday Kobo code.

[Explore prompts and tools](https://kobolang.org/language-reference#ai)

## From zero to“Hello, world.”

Install the.NET 11 SDK, get the Kobo compiler, and build your first program. The generated assembly is a regular.NET app.

[Follow the getting started guide](https://kobolang.org/get-started) [Download the complete guide](https://kobolang.org/docs/get-started.md)

```
# Install the preview compiler
$ dotnet tool install --global thinkmine.kobo.lang --prerelease

# Compile and run
$ kobo build --source hello.kobo --output-directory ./build --name Hello
$ dotnet ./build/Hello.dll

Hello, world!
```

One small source file. A native.NET assembly.

## One language.Two ways in.

Start on its own, or bring Kobo to the project you already have.

STANDALONE

### Build a Kobo app

Install the CLI, compile one file or a whole folder, and run the resulting assembly with.NET.

`dotnet tool install --global thinkmine.kobo.lang --prerelease` [Start with the CLI](https://kobolang.org/get-started#standalone)

KOBO PROJECT

### Keep your existing project

Add BuildTools to an SDK-style.NET project. Kobo files participate in the project build.

`dotnet add package thinkmine.kobo.lang.buildtools --prerelease` [Integrate with BuildTools](https://kobolang.org/get-started#buildtools)