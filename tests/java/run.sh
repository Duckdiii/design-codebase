#!/usr/bin/env bash
# Proves that assets/java/ArchitectureTest.java passes clean code and fails each violation.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
template="$here/../../skills/design-codebase/assets/java/ArchitectureTest.java"
work=$(mktemp -d)
pkg="$work/src/main/java/com/example/shop"
testdir="$work/src/test/java/com/example/shop"

reset() {
  rm -rf "$work/src" "$work/target"
  mkdir -p "$pkg/catalog/internal" "$pkg/order" "$testdir"
  cp "$here/pom.xml" "$work/"
  cp "$template" "$testdir/"
  printf 'package com.example.shop.catalog;\npublic class Catalog {}\n' > "$pkg/catalog/Catalog.java"
  printf 'package com.example.shop.catalog.internal;\npublic class Repo {}\n' > "$pkg/catalog/internal/Repo.java"
  printf 'package com.example.shop.order;\npublic class Order { com.example.shop.catalog.Catalog c; }\n' > "$pkg/order/Order.java"
}

expect() { # expect pass|fail <label> [text that must appear in the output]
  local result=pass
  mvn -B -f "$work/pom.xml" test > "$work/log" 2>&1 || result=fail
  if [ "$result" != "$1" ] || { [ -n "${3:-}" ] && ! grep -q "$3" "$work/log"; }; then
    echo "NOT OK: $2 (expected $1, got $result)"; tail -60 "$work/log"; exit 1
  fi
  echo "ok: $2"
}

reverse_dependency() {
  printf 'package com.example.shop.catalog;\npublic class Catalog { com.example.shop.order.Order o; }\n' > "$pkg/catalog/Catalog.java"
}

reset; expect pass "clean project"
reset; reverse_dependency; expect fail "undeclared dependency and cycle" modulesHaveNoCycles
reset; printf 'package com.example.shop.order;\npublic class Order { com.example.shop.catalog.internal.Repo r; }\n' > "$pkg/order/Order.java"
expect fail "access to internal" internalPackagesStayInsideTheirModule
reset; mkdir -p "$pkg/sneaky"; printf 'package com.example.shop.sneaky;\npublic class X {}\n' > "$pkg/sneaky/X.java"
expect fail "undeclared package" everyPackageIsADeclaredModule

# Baseline: an old violation is recorded and tolerated, a new one is not.
reset; reverse_dependency
sed -i 's/FREEZE = false/FREEZE = true/' "$testdir/ArchitectureTest.java"
mkdir -p "$work/src/test/resources"
printf 'freeze.store.default.path=src/test/resources/archunit_store\nfreeze.store.default.allowStoreCreation=true\n' > "$work/src/test/resources/archunit.properties"
expect pass "baseline recorded"
sed -i 's/allowStoreCreation=true/allowStoreCreation=false/' "$work/src/test/resources/archunit.properties"
rm -rf "$work/target"; expect pass "old violation tolerated"
printf 'package com.example.shop.catalog;\npublic class Extra { com.example.shop.order.Order o; }\n' > "$pkg/catalog/Extra.java"
expect fail "new violation over baseline" Extra
