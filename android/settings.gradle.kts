// settings.gradle.kts — Flutter Kotlin DSL (ไม่มี apply(from=...) แล้ว)

pluginManagement {
    // โหลด path ของ Flutter SDK จาก local.properties หรือ ENV
    val props = java.util.Properties()
    val localProps = file("local.properties")
    if (localProps.exists()) {
        localProps.inputStream().use { props.load(it) }
    }
    val flutterSdkPath = props.getProperty("flutter.sdk")
        ?: System.getenv("FLUTTER_SDK")
        ?: error("Flutter SDK not found. Set flutter.sdk in local.properties or FLUTTER_SDK env.")

    // ใช้ includeBuild ของ Flutter แทนการ apply script เดิม
    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

dependencyResolutionManagement {
    // 👇 เปลี่ยนเป็น PREFER_PROJECT เพื่อให้ปลั๊กอินเพิ่ม repo ฝั่ง project ได้ ไม่พัง
    repositoriesMode.set(
        org.gradle.api.initialization.resolve.RepositoriesMode.PREFER_PROJECT
    )
    repositories {
        google()
        mavenCentral()
    }
}

// ใช้ Plugin DSL ตามข้อกำหนดใหม่ของ Flutter
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "8.6.1" apply false
    id("org.jetbrains.kotlin.android") version "2.1.0" apply false
    // ถ้าจะใช้ Firebase/Crashlytics ให้เพิ่มเวอร์ชันตรงนี้ แล้วไป apply ใน app/build.gradle.kts
    id("com.google.gms.google-services") version "4.4.2" apply false
    id("com.google.firebase.crashlytics") version "2.9.9" apply false
}

rootProject.name = "ggez2"
include(":app")
