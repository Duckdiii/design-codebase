---
name: design-codebase
description: Use when starting a Java/Spring Boot codebase that AI agents will build on, or when assessing an existing one before growing it - module design, maintainability and scaling review, refactoring roadmap, and architecture rules enforced by tests.
---

# Design codebase

AI agents copy the code that is already there. This skill gets the structure right
first, then turns it into tests so it stays that way.

Reply in the user's language.

## Scope

Java 17+ and Spring Boot, built as a modular monolith. For any other stack, say so
and offer advice only, without claiming the rules below apply.

## Pick a mode

| Situation | Mode | Follow |
|---|---|---|
| No code yet, or only a generated skeleton | `new` | `references/new.md` |
| Working code that has to grow or change | `assess` | `references/assess.md` |

If unsure, look at the repository before asking.

Both modes write `architecture.yml` (`references/architecture-yml.md`) and an
ArchUnit test built from `assets/ArchitectureTest.java`.

## Rules for both modes

1. **Ask before designing.** You need the features, expected users and data,
   team size and deadline. Ask one question at a time and skip what the
   repository or the user already answered.
2. **Get approval.** Show the design or the findings and wait for a yes before
   writing or moving code.
3. **Simplest design that meets the stated need.** No microservices, queues,
   caches or extra layers without a requirement or a measurement that calls for
   them. Name the signal that would justify adding each one later.
4. **Evidence over opinion.** Every finding cites a file and line, or a number
   from a command you ran. Mark anything else as a guess.
5. **Do not promise scale.** Reading code cannot show how much load a system
   takes. Say what a load test would have to measure.

## The architecture contract

Once the user approves `architecture.yml` and the test:

- Never edit `architecture.yml`, the architecture test, `archunit.properties` or
  the frozen violation store to make a build pass. Fix the code instead.
- If a rule is wrong for a new requirement, stop. Explain the conflict, propose
  the change and a short decision record in `docs/adr/`, and wait for the user.

These are instructions, not a lock. To protect the rules for real, tell the user to
require the test in CI, protect the main branch, and require their own review for
changes to those files (for example with `CODEOWNERS`).
