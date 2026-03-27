// android/build.gradle.kts — unify build dir like Flutter's default

import org.gradle.api.tasks.Delete

// รวมให้ build ทั้งหมดไปอยู่ที่ <root>/build
rootProject.buildDir = file("../build")

// ให้ทุก subproject (เช่น :app) ไปเขียนที่ <root>/build/<module-name>
subprojects {
    buildDir = file("${rootProject.buildDir}/${project.name}")
}

// ให้โมดูลอื่น ๆ ประเมินหลัง :app (เหมือนเทมเพลต Flutter)
subprojects {
    evaluationDependsOn(":app")
}

// งานล้าง build ทั้งโปรเจกต์
tasks.register<Delete>("clean") {
    delete(rootProject.buildDir)
}
