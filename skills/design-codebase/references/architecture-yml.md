# architecture.yml

```yaml
root: src                        # folder that holds the modules
# basePackage: com.example.shop  # Java uses this instead of root
modules:
  - name: catalog
    dependsOn: []
  - name: order
    dependsOn: [catalog]
```

- `name` is the folder or package directly under the root.
- `dependsOn` lists every module this one may use. Anything else is forbidden.
- Other modules use only the module's public API, never `internal`.
- No cycles.

In an existing project, list every top-level folder that exists today, legacy
ones included. Undeclared folders fail the check.

How this file becomes a check depends on the stack: see `stacks/`.
