import com.android.build.gradle.BaseExtension
import java.io.File

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Set new build directory
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get().asFile
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    val newSubprojectBuildDir = File(newBuildDir, project.name)
    project.buildDir = newSubprojectBuildDir
}

subprojects {
    plugins.withType<com.android.build.gradle.BasePlugin> {
        extensions.findByType<BaseExtension>()?.let { androidExt ->
            if (androidExt.namespace == null) {
                androidExt.namespace = project.group.toString()
            }
        }
    }
}

// ✅ Fix: Use `project.extensions.findByType()` instead of `configure()`
subprojects {
    afterEvaluate {
        if (plugins.hasPlugin("com.android.application") || plugins.hasPlugin("com.android.library")) {
            extensions.findByType<BaseExtension>()?.apply {
                compileSdkVersion(34)
                buildToolsVersion("34.0.0")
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
