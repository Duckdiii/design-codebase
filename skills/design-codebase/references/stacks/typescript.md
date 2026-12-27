# Stack: TypeScript / JavaScript

Detected by `package.json`. Rules are enforced with dependency-cruiser.

- **Scaffold:** use the framework's official generator.
- **Layout:** `<root>/<module>/index.ts` is the public API;
  `<root>/<module>/internal/` is private. `root` defaults to `src`.
- **architecture.yml:** `root: src` plus `modules`.
- **Enforce:** `npm i -D dependency-cruiser js-yaml`, copy
  `assets/typescript/dependency-cruiser.cjs` to `.dependency-cruiser.cjs`, run
  `npx depcruise src` (use the value of `root`).
- **Existing violations:** run `npx depcruise-baseline src` once, commit the file,
  then check with `npx depcruise src --ignore-known`.
- **Measure:** `npx depcruise src` for dependencies and cycles; the project's
  coverage command; churn from git.
- **Scaling risks to look for:** in-memory sessions or caches, local file
  storage, in-process scheduled jobs, unpaginated queries.

Framework conventions such as file-based routing may not fit one folder per
module. Say so, and put business modules in their own root (for example
`src/modules`) with routes as a thin layer outside it.
