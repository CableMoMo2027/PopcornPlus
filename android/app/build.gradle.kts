plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Flutter plugin ฝั่งโมดูล (ต้องมี)
    id("dev.flutter.flutter-gradle-plugin")
    // ถ้าใช้ Firebase/Crashlytics ค่อยเปิด (และต้องประกาศเวอร์ชันใน settings.gradle.kts)
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}

android {
    namespace = "com.example.ggez2"

    // ค่านี้มาจาก Flutter plugin
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.ggez2"
        minSdk = 27
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // ใช้ Java 17 ให้ตรงกับ AGP 8.x และเปิด desugaring
    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
        debug {
            // ค่าปริยาย
        }
    }
}

// บอกตำแหน่ง Flutter module
flutter {
    source = "../.."
}

dependencies {
    // ✅ สำคัญ: ใส่ dependency ให้ core library desugaring
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")

    // (ถ้าคุณใช้ Firebase ให้ค่อยเพิ่ม BOM/ไลบรารีอื่น ๆ ตามต้องการ)
    // implementation(platform("com.google.firebase:firebase-bom:33.3.0"))
    // implementation("com.google.firebase:firebase-analytics")
}

