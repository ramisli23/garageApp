plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    
    // 🔥 Plugin Firebase (Google Services)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.garage"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // 📱 Identifiant unique de ton application
        applicationId = "com.example.garage"
        minSdkVersion(23) // Modifiez cette ligne pour mettre à jour la version minimale du SDK
        targetSdkVersion(30)
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug") // à changer plus tard si tu signes l'apk
        }
    }
}

flutter {
    source = "../.."
}
