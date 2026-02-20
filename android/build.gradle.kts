allprojects {
    repositories {
        google()        // Google repo borligi muhim
        mavenCentral()  // Maven Central borligi muhim
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build") // build fayllari temp_app kabi boshqa joyda bo‘lishi uchun
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

// Flutter clean task ishlashi uchun
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}