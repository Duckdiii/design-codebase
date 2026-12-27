#!/usr/bin/env bash
# Proves that assets/typescript/dependency-cruiser.cjs passes clean code and fails each violation.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
config="$here/../../skills/design-codebase/assets/typescript/dependency-cruiser.cjs"
work=$(mktemp -d)
cd "$work"
npm init -y >/dev/null
npm i -D --silent --ignore-scripts dependency-cruiser js-yaml typescript
cp "$config" .dependency-cruiser.cjs
printf 'root: src\nmodules:\n  - name: catalog\n    dependsOn: []\n  - name: order\n    dependsOn: [catalog]\n' > architecture.yml

reset() {
  rm -rf src .dependency-cruiser-known-violations.json
  mkdir -p src/catalog/internal src/order
  echo 'export const catalog = 1;' > src/catalog/index.ts
  echo 'export const repo = 1;' > src/catalog/internal/repo.ts
  printf 'import { catalog } from "../catalog";\nexport const order = catalog;\n' > src/order/index.ts
}

expect() { # expect pass|fail <label> <text in output> [depcruise args]
  local want=$1 label=$2 text=$3 result=pass
  shift 3
  npx --no-install depcruise src "$@" > log 2>&1 || result=fail
  if [ "$result" != "$want" ] || ! grep -q "$text" log; then
    echo "NOT OK: $label (expected $want, got $result)"; cat log; exit 1
  fi
  echo "ok: $label"
}

reverse_dependency() {
  printf 'import type { order } from "../order";\nexport const catalog = 1;\n' > src/catalog/index.ts
}

reset; expect pass "clean project" "no dependency violations"
reset; reverse_dependency; expect fail "undeclared type-only dependency" catalog-undeclared-dependency
reset; printf 'import { repo } from "../catalog/internal/repo";\nexport const order = repo;\n' > src/order/index.ts
expect fail "access to internal" catalog-internal-is-private
reset; mkdir src/sneaky; echo 'export const x = 1;' > src/sneaky/a.ts; expect fail "undeclared folder" sneaky
reset; printf 'import { a } from "./nope";\nexport const order = a;\n' > src/order/index.ts
expect fail "unresolvable import" unresolvable

reset; reverse_dependency; npx --no-install depcruise-baseline src >/dev/null
expect pass "old violation tolerated" "known violations ignored" --ignore-known
printf 'import { order } from "../order";\nexport const extra = order;\n' > src/catalog/extra.ts
expect fail "new violation over baseline" extra.ts --ignore-known
