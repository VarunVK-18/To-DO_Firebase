// android/app/build.gradle.kts

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")

    // Apply Google Services plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.to_doapk"
    compileSdk = 34 // Use your flutter.compileSdkVersion if defined
    ndkVersion = "27.0.12077973" // <-- add/update this line

    defaultConfig {
        applicationId = "com.example.to_doapk"
        minSdk = flutter.minSdkVersion
        targetSdk = 34
        versionCode = 1
        versionName = "1.0.0"
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
