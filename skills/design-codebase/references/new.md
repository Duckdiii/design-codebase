# Mode: new

## 1. Understand
Collect: what the product does, the main use cases, who uses it and how many,
data that must stay consistent, external services, team size, deadline, and the
preferred stack. If the user has no preference, propose one and say why.

## 2. Propose modules
- One module per business capability, not per technical layer.
- Each module: one sentence of responsibility, the data it owns, its public API,
  the modules it depends on. No cycles.
- Start with as few modules as the use cases justify.

Show a table and a dependency diagram, name the main trade-off, and wait for
approval.

## 3. Scaffold
Follow the stack file for the generator and layout. Write `architecture.yml`, then
the check.

## 4. Build one reference feature
Implement one real use case end to end: entry point, logic, persistence,
validation, error handling, tests. Later code will copy it, so keep it small and
correct. Point to it in the project's `AGENTS.md` or `CLAUDE.md`.

## 5. Verify
Run the build and tests, then the proof step in `SKILL.md`.
