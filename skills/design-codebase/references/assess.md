# Mode: assess

Read and measure first. Change no code until the user approves the report.

## 1. Goal
Ask what has to change: new features, more users or data, more developers, and by
when. "Scale" means nothing until one of these is named.

## 2. Measure
Use what the project already has; report anything you could not run.

| Question | How |
|---|---|
| What depends on what | imports per top-level package, or `jdeps` |
| Dependency cycles | ArchUnit slices rule |
| Where change concentrates | `git log --since="6 months ago" --name-only --pretty=format: -- '*.java' \| sort \| uniq -c \| sort -rn \| head -20` |
| Oversized classes | line counts of `*.java` files |
| Test safety net | build and test run; JaCoCo if configured |
| Data access risks | queries in loops, missing pagination, missing indexes in migrations |
| Running more than one instance | in-memory sessions or caches, local file storage, scheduled jobs |

A shallow clone hides history; say so instead of reporting churn from it.

## 3. Report
Write `docs/architecture-assessment.md`:

1. Goal and constraints.
2. What to keep, and why.
3. Findings, ordered by how much they block the goal. Each has evidence, impact
   and effort (S, M, L).
4. Target module map, next to the current one.
5. Roadmap in small steps. Each step leaves the system working, and starts with
   the tests needed to change that area safely.
6. What you did not check.

Default to refactoring in place. Propose a rewrite only with evidence that no
incremental path works.

## 4. Lock in gradually
Write `architecture.yml` covering every top-level package that exists today, with
the dependencies the target design allows. Generate the
test with freezing turned on, so current violations are recorded and only new ones
fail. Commit the violation store. Remove entries as the roadmap fixes them.
