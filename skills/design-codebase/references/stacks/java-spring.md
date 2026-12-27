# Stack: Java / Spring Boot

Detected by `pom.xml` or `build.gradle`. Java 17+. Rules are enforced with ArchUnit.

- **Scaffold:** base the project on Spring Initializr output; do not hand-write
  build files from memory.
- **Layout:** `<base>.<module>` is the public API, `<base>.<module>.internal` is
  private.
- **architecture.yml:** `basePackage` plus `modules`.
- **Enforce:** copy `assets/java/ArchitectureTest.java` into
  `src/test/java/<basePackage>/`, set the package, `BASE` and `ALLOWED` from the
  YAML, and add `com.tngtech.archunit:archunit-junit5` (test scope, current
  version). The test also needs JUnit 5: Spring Boot projects get it from
  `spring-boot-starter-test`; otherwise add `org.junit.jupiter:junit-jupiter`.
  The test holds a copy of the YAML: change both together.
- **Existing violations:** set `FREEZE = true` and add
  `src/test/resources/archunit.properties`:

  ```properties
  freeze.store.default.path=src/test/resources/archunit_store
  freeze.store.default.allowStoreCreation=true
  ```

  Run the tests once, commit the store, then set `allowStoreCreation=false`.
- **Measure:** `jdeps` or imports per package; ArchUnit slices for cycles; JaCoCo
  if configured; churn from git.
- **Scaling risks to look for:** queries in loops, missing pagination or indexes,
  in-memory sessions or caches, local file storage, scheduled jobs that would run
  on every instance.
