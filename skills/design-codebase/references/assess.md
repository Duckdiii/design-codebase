# Mode: assess

Read and measure first. Change no code until the user approves the report.

## 1. Goal
Ask what has to change: new features, more users or data, more developers, and by
when. "Scale" means nothing until one of these is named.

## 2. Measure
Use what the project already has and the tools in the stack file. Report anything
you could not run.

| Question | How |
|---|---|
| What depends on what, and are there cycles | stack file |
| Where change concentrates | `git log --since="6 months ago" --name-only --pretty=format: \| sort \| uniq -c \| sort -rn \| head -20` |
| Oversized files | line counts of source files |
| Test safety net | build and test run; coverage if configured |
| Data access and multi-instance risks | stack file |

A shallow clone hides history; say so instead of reporting churn from it.

## 3. Check the critical flows
Structure metrics miss the bugs that hurt most. List the flows where a mistake
costs money, data or trust (payment, stock or quota, sign-in, anything owned by a
user), then read each one from the entry point to the database.

| Ask | Look for |
|---|---|
| Which values does the server take from the client? | price, amount, role, status, ids |
| Does the caller own the record it names? | lookups by id alone |
| What if two requests run at once? | check then write with no lock or constraint |
| What if a callback is repeated, late or forged? | signature, amount, idempotency |
| What happens before the commit? | messages or mail sent inside a transaction |
| Is every offered feature finished? | data saved and never used |

Before reporting one, search for the guard elsewhere (filter, annotation,
constraint). Say whether you reproduced it or only read the code. This is a
targeted read, not a security audit; say which flows you skipped.

## 4. Report
Write `docs/architecture-assessment.md`:

1. Goal and constraints.
2. What to keep, and why.
3. Findings: exploitable and data-corrupting bugs first, then the rest by how
   much they block the goal. Each has evidence, impact
   and effort (S, M, L).
4. Target module map, next to the current one.
5. Roadmap in small steps. Each step leaves the system working, and starts with
   the tests needed to change that area safely.
6. What you did not check.

Default to refactoring in place. Propose a rewrite only with evidence that no
incremental path works.

## 5. Lock in gradually
Write `architecture.yml` covering every top-level folder that exists today, with
the dependencies the target design allows. Set up the check with a baseline (stack
file) so current violations are recorded and only new ones fail. Commit the
baseline. Remove entries as the roadmap fixes them.
