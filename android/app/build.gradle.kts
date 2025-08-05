plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.credbro"
    compileSdk = flutter.compileSdkVersion

    // ✅ Explicitly set required NDK version
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.credbro"

        // ✅ Override Flutter's default minSdk with required version
        minSdk = 23
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        multiDexEnabled = true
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

dependencies {
    implementation( platform("com.google.firebase:firebase-bom:33.16.0"))
    // Add Firebase-specific dependencies here if needed
    implementation("com.google.firebase:firebase-auth")
    implementation ("com.google.firebase:firebase-appcheck-playintegrity")


}
