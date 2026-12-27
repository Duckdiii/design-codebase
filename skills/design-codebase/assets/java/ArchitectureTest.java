package com.example.shop;

import static com.tngtech.archunit.lang.syntax.ArchRuleDefinition.noClasses;
import static com.tngtech.archunit.library.dependencies.SlicesRuleDefinition.slices;
import static org.junit.jupiter.api.Assertions.assertEquals;

import com.tngtech.archunit.core.domain.JavaClass;
import com.tngtech.archunit.core.domain.JavaClasses;
import com.tngtech.archunit.core.importer.ClassFileImporter;
import com.tngtech.archunit.core.importer.ImportOption;
import com.tngtech.archunit.lang.ArchRule;
import com.tngtech.archunit.library.freeze.FreezingArchRule;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.junit.jupiter.api.Test;

/** Mirrors architecture.yml. Change both together, with a human's approval. */
class ArchitectureTest {

    private static final String BASE = "com.example.shop";

    private static final Map<String, Set<String>> ALLOWED = Map.of(
            "catalog", Set.of(),
            "order", Set.of("catalog"));

    /** true for existing codebases: record current violations, fail on new ones. */
    private static final boolean FREEZE = false;

    private final JavaClasses classes = new ClassFileImporter()
            .withImportOption(ImportOption.Predefined.DO_NOT_INCLUDE_TESTS)
            .importPackages(BASE);

    @Test
    void everyPackageIsADeclaredModule() {
        Set<String> found = new TreeSet<>();
        for (JavaClass c : classes) {
            String name = c.getPackageName();
            if (name.startsWith(BASE + ".")) {
                found.add(name.substring(BASE.length() + 1).split("\\.")[0]);
            }
        }
        assertEquals(new TreeSet<>(ALLOWED.keySet()), found,
                "Packages under " + BASE + " must match the declared modules");
    }

    @Test
    void modulesUseOnlyDeclaredDependencies() {
        ALLOWED.forEach((from, allowed) -> ALLOWED.keySet().stream()
                .filter(to -> !to.equals(from) && !allowed.contains(to))
                .forEach(to -> check(noClasses()
                        .that().resideInAPackage(BASE + "." + from + "..")
                        .should().dependOnClassesThat()
                        .resideInAPackage(BASE + "." + to + ".."))));
    }

    @Test
    void internalPackagesStayInsideTheirModule() {
        ALLOWED.keySet().forEach(module -> check(noClasses()
                .that().resideOutsideOfPackage(BASE + "." + module + "..")
                .should().dependOnClassesThat()
                .resideInAPackage(BASE + "." + module + ".internal..")
                .allowEmptyShould(true)));
    }

    @Test
    void modulesHaveNoCycles() {
        check(slices().matching(BASE + ".(*)..").should().beFreeOfCycles());
    }

    private void check(ArchRule rule) {
        (FREEZE ? FreezingArchRule.freeze(rule) : rule).check(classes);
    }
}
