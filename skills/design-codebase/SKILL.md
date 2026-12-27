---
name: design-codebase
description: Use when starting a codebase that AI agents will build on, or when assessing an existing one before growing it - module design, maintainability and scaling review, refactoring roadmap, and enforced architecture rules. Any language; tested templates vary by stack.
---

# Design codebase

AI agents copy the code that is already there. This skill gets the structure right
first, then turns it into checks so it stays that way.

Reply in the user's language.

## 1. Pick a mode

| Situation | Mode | Follow |
|---|---|---|
| No code yet, or only a generated skeleton | `new` | `references/new.md` |
| Working code that has to grow or change | `assess` | `references/assess.md` |

If unsure, look at the repository before asking.

## 2. Pick the stack file

| Repository has | Read only |
|---|---|
| `pom.xml`, `build.gradle` | `references/stacks/java-spring.md` |
| `package.json` | `references/stacks/typescript.md` |
| anything else | `references/stacks/generic.md` |

A repository may hold several stacks (backend and frontend). Treat each separately.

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

## Proof step

A rule counts only after you have seen it fail:

1. Run the check: it passes (or reports only baseline violations).
2. Add one forbidden import on purpose.
3. Run it again: it fails and names that import.
4. Remove the import and run it once more.

Report the commands and results. If you could not do this, say the rules are not
verified.

## The architecture contract

Once the user approves `architecture.yml` and the check:

- Never edit `architecture.yml`, the rule files or the baseline to make a build
  pass. Fix the code instead.
- If a rule is wrong for a new requirement, stop. Explain the conflict, propose
  the change and a short decision record in `docs/adr/`, and wait for the user.

These are instructions, not a lock. To protect the rules, offer the files in
`assets/ci/` and tell the user to require the check and code owner review on the
main branch.
