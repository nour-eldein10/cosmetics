allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

subprojects {
    // Remove or comment out this line - it can cause circular dependencies
    // project.evaluationDependsOn(":app")
}

tasks.register("clean", Delete) {
    delete rootProject.buildDir
}