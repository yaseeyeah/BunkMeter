allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    tasks.matching { it.name.startsWith("lintVital") }.configureEach {
        enabled = false
    }
    if (project.name != "app") {
        project.afterEvaluate {
            extensions.findByName("android")?.let { ext ->
                val getVersion = ext.javaClass.methods.firstOrNull {
                    it.name == "getCompileSdk" && it.parameterCount == 0
                }
                val current = getVersion?.invoke(ext) as? Int ?: 0
                if (current < 36) {
                    val setSdk = ext.javaClass.methods.firstOrNull {
                        it.name == "setCompileSdk" && it.parameterCount == 1
                    }
                    setSdk?.invoke(ext, 36)
                    val compileSdkVersion = ext.javaClass.methods.firstOrNull {
                        it.name == "compileSdkVersion" &&
                            it.parameterCount == 1 &&
                            it.parameterTypes[0] == Int::class.javaPrimitiveType
                    }
                    compileSdkVersion?.invoke(ext, 36)
                }
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
