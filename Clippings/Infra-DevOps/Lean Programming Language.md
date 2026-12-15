---
title: "Lean Programming Language"
source: "https://lean-lang.org/"
author:
published: 2026-12-01
created: 2026-12-09
description: "Lean is an open-source programming language and proof assistant that enables correct, maintainable, and formally verified code."
tags:
  - "clippings"
  - "devops-practice"
---
## Lean in Action

Showcasing real-world applications.

[![Image of a grid with the LEAN logo with Mathlib below.](https://lean-lang.org/static/png/mathlib.png)](https://lean-lang.org/use-cases/mathlib)

Image of a grid with the LEAN logo with Mathlib below.

[Mathlib is Lean's comprehensive mathematical library containing over a million lines of formalized mathematics spanning algebra, analysis, topology, probability, and computer science. This community-driven resource enables mathematicians to tackle frontier research problems and engineers to build verified systems by providing a rigorously verified foundation of mathematical knowledge that eliminates duplication of effort.](https://lean-lang.org/use-cases/mathlib)[![Aeneas (the greek mythology character) hurt by an arrow, with a finger in the head](https://lean-lang.org/static/png/aeneas.png)

Aeneas (the greek mythology character) hurt by an arrow, with a finger in the head

Aeneas takes a novel approach to Rust verification. Unlike other verification approaches that must reason about memory directly, Aeneas leverages Rust's rich type system to eliminate memory reasoning entirely for many Rust programs.](https://lean-lang.org/use-cases/aeneas)[![A green background with a stylized cedar tree image and the word cedar](https://lean-lang.org/static/png/cedar.png)

A green background with a stylized cedar tree image and the word cedar

AWS uses Lean and verification-guided development to formally verify Cedar, the AWS authorization policy language. The approach involves creating executable models in Lean, proving security properties, and validating them against production code through differential testing. This achieves high assurance with minimal runtime overhead, demonstrating Lean's viability for verifying critical software.](https://lean-lang.org/use-cases/cedar)

![The Tau Ceti logo](https://lean-lang.org/static/png/tauceti.png)

### Tau Ceti

Tau Ceti uses AI to build a reusable library of formalized mathematics on top of Mathlib. Humans direct the work through curated roadmaps, AI contributors write and review the code, and Lean's kernel checks the proofs. Recent results include Burnside's theorem, Carathéodory's boundary extension theorem, and Schur–Weyl duality. The goal is to provide the foundations researchers need to reach the mathematical research frontier.

[Read more](https://lean-lang.org/use-cases/tau-ceti)

![Pierre de Fermat painting by Rolland Lefebvre](https://lean-lang.org/static/png/fermat.png)

### Fermat's Last Theorem

The Fermat's Last Theorem project is formalizing one of mathematics' most complex proofs in Lean, demonstrating the proof assistant's capacity to handle frontier research mathematics. This ambitious work is creating formalized definitions for advanced number-theoretic objects, enabling mathematicians to build machine-verified proofs of cutting-edge results while establishing Lean as a powerful platform for mathematical collaboration.

[Read more](https://lean-lang.org/use-cases/flt)

> Lean enables large-scale collaboration by allowing mathematicians to break down complex proofs into smaller, verifiable components \[…\] With Lean, we are beginning to see how AI can accelerate the formalization of mathematics, opening up new possibilities for research.

Terence TaoMathematician, UCLA

> Mathematical Superintelligence (MSI) with Lean will play a critical role in any industry where safety is paramount, including aerospace, automotive, and medical technology.

Tudor AchimCo-Founder and CEO, Harmonic

> At Google DeepMind, we used Lean to build AlphaProof, a new reinforcement-learning based system for formal math reasoning. Lean’s extensibility and verification capabilities were key in enabling the development of AlphaProof.

Pushmeet KohliVP, Science and Strategic Initiatives, Google DeepMind

> Lean has become a key enabler in scaling automated reasoning at Amazon. Its capacity to verify complex systems involving advanced mathematical concepts has transformed how we tackle problems once thought too complex or impractical. Lean is an indispensable tool in modern, large-scale software engineering, helping ensure soundness, correctness, and verified AI across our systems.

Byron CookVP and Distinguished Scientist, AWS

> Lean is the core verification technology behind Cedar, the open-source authorization language that powers cloud services like Amazon Verified Permissions and AWS Verified Access \[…\] Lean’s efficiency, extensive libraries, and vibrant community enable us to develop and maintain Cedar at scale, while ensuring the key correctness and security properties that our users depend on.

Emina TorlakSenior Principal Applied Scientist, AWS

A single proof guarantees correctness for every possible input a function could receive, not just the tested examples.

There's no separate spec language. You write proofs in the same language you write your program in.

Service.lean

Service.lean

```lean
/-- The only paths this service answers. -/
def route : String → Option String
  | "/"       => some "hello from Lean"
  | "/health" => some "ok"
  | _         => none

instance : Handler Service where
  onRequest _ req := do
    match route (toString req.line.uri.path) with
    | some body =>
      Response.ok
      |>.text body

    | none =>
      Response.new
      |>.status .notFound
      |>.text "not found"

/-- Nothing outside the table is reachable. -/
theorem route_closed (p : String) :
    route p ≠ none → p = "/" ∨ p = "/health" := byp:String⊢ route p ≠ none → p = "/" ∨ p = "/health"
  grind [route]All goals completed! 🐙
```

Use more powerful tactics to combine many elementary steps into one, so you spend less time on routine reasoning.

Lean's Infoview shows your current goal and hypotheses live, updating with every tactic so you always know what's left to prove.

Infinitude.lean

InfinitudeOfPrimes.lean

```lean
/-- Euclid's theorem on the infinitude of primes.
Here given in the form:
  for every `n`,
  there exists a prime number `p ≥ n`. -/
theorem exists_infinite_primes (n : ℕ) :
    ∃ p, n ≤ p ∧ Prime p := byn:ℕ⊢ ∃ p, n ≤ p ∧ Prime p
  let p := minFac (factorial n + 1)n:ℕp:ℕ := (n ! + 1).minFac⊢ ∃ p, n ≤ p ∧ Prime p
  have f1 : factorial n + 1 ≠ 1 :=
    ne_of_gt <| succ_lt_succ <| factorial_pos _n:ℕp:ℕ := (n ! + 1).minFacf1:n ! + 1 ≠ 1⊢ ∃ p, n ≤ p ∧ Prime p
  have pp : Prime p := minFac_prime f1n:ℕp:ℕ := (n ! + 1).minFacf1:n ! + 1 ≠ 1pp:Prime p⊢ ∃ p, n ≤ p ∧ Prime p
  have np : n ≤ p :=
    le_of_not_ge fun h =>
      have h₁ : p ∣ factorial n :=
        dvd_factorial (minFac_pos _) h
      have h₂ : p ∣ 1 :=
        (Nat.dvd_add_iff_right h₁).2 (minFac_dvd _)
      pp.not_dvd_one h₂n:ℕp:ℕ := (n ! + 1).minFacf1:n ! + 1 ≠ 1pp:Prime pnp:n ≤ p⊢ ∃ p, n ≤ p ∧ Prime p
  exact ⟨p, np, pp⟩All goals completed! 🐙
```

## The Organization Behind Lean

Lean FRO supports the people, systems, documentation, automation, and community work that help Lean grow from a research tool into durable public infrastructure.

### A focused mission

The Lean Focused Research Organization envisions a future where Lean drives innovation and progress across formal mathematics, software and hardware verification, and software development.

[Read the roadmap →](https://lean-lang.org/fro/roadmap)

DECEMEBER 2026

Nature publishes [What is Lean? A guide to the software verifying AI maths breakthroughs](https://www.nature.com/articles/d41586-026-03876-5); Amazon AWS announces [Project C2](https://www.aboutamazon.com/news/aws/aws-project-c2-finds-bugs-ai-models-miss) and [Greenlight](https://spectrum.ieee.org/aws-greenlight-formal-logic-agents) both built on Lean; HuggingFace now [natively supports Lean](https://huggingface.co/docs/hub/formal-proofs); the Wall Street Journal names The Proof in the Code one of the [10 Best Books of 2026](https://www.wsj.com/arts-culture/books/the-10-best-books-of-2026-e82459b7)

OCTOBER 2026

OpenAI [announces](https://openai.com/index/building-scientific-understanding-with-academic-communities/) a Lean-verified refutation of the Exponential Time Hypothesis and results on the Kakeya and Stein restriction conjectures, covered by [New Scientist](https://www.newscientist.com/article/2596045-ai-refutes-30-year-old-mathematical-assumption-in-computer-science/); Axiom [releases](https://axiommath.ai/research/the-enormous-theorem-formalized/) the first complete [Lean formalization](https://cfsg.axiommath.ai/) of the Classification of Finite Simple Groups; [&Truth](https://andtruth.com/press/andtruth-emerges-from-stealth/) launches out of stealth with $70M in seed funding for Lean-based software verification, covered by [The New York Times](https://www.nytimes.com/2026/10/29/science/ai-eradicate-computer-bugs.html); Google DeepMind's [Gemini 4 Argon](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-4-argon/) and Anthropic's [Claude](https://www.anthropic.com/research/designing-efficient-quantum-circuits) design efficient quantum circuits, with key components verified in Lean; Google DeepMind [publishes](https://arxiv.org/pdf/2610.22603) a Gemini-based agentic pipeline for the Busy Beaver problem, integrating formal theorem proving in Lean