# Mode: new

## 1. Understand
Collect: what the product does, the main use cases, who uses it and how many,
data that must stay consistent, external services, team size, deadline.

## 2. Propose modules
- One module per business capability, not per technical layer.
- Each module: one sentence of responsibility, the data it owns, its public API,
  the modules it depends on. No cycles.
- Start with as few modules as the use cases justify.

Show a table and a dependency diagram, name the main trade-off, and wait for
approval.

## 3. Scaffold
- Base the project on Spring Initializr output; do not hand-write build files
  from memory.
- Layout: `<base>.<module>` for the public API, `<base>.<module>.internal` for
  everything else.
- Write `architecture.yml`, then the architecture test.

## 4. Build one reference feature
Implement one real use case end to end: controller, service, persistence,
validation, error handling, tests. Later code will copy it, so keep it small and
correct. Point to it in the project's `AGENTS.md` or `CLAUDE.md`.

## 5. Verify
Run the build and tests. Break one dependency rule on purpose, confirm the test
fails, then undo it. Report what you ran and what you saw.
