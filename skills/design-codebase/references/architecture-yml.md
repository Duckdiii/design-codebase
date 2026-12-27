# architecture.yml

```yaml
basePackage: com.example.shop
modules:
  - name: catalog
    dependsOn: []
  - name: order
    dependsOn: [catalog]
```

- `name` is the package directly under `basePackage`.
- `dependsOn` lists every module this one may use. Anything else is forbidden.
- Other modules use only the module's root package, never `internal`.

## Turning it into the test

Copy `assets/ArchitectureTest.java` into `src/test/java/<basePackage>/`, set the
package, `BASE` and `ALLOWED` from the YAML, and add
`com.tngtech.archunit:archunit-junit5` (test scope, current version).

The YAML is the design record; the test holds a copy. Change both together, only
with the user's approval. Nothing checks yet that they match.

## Existing violations (assess mode only)

List every top-level package that exists today, legacy ones included: the
package check is not frozen and fails on any undeclared package.

Set `FREEZE = true` and add `src/test/resources/archunit.properties`:

```properties
freeze.store.default.path=src/test/resources/archunit_store
freeze.store.default.allowStoreCreation=true
```

Run the tests once, commit the store, then set `allowStoreCreation=false`.
