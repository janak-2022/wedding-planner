import java.io.FileInputStream
import java.nio.charset.StandardCharsets
import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("keystore.properties")
if (keystorePropertiesFile.exists()) {
    FileInputStream(keystorePropertiesFile).use { stream ->
        keystoreProperties.load(stream.reader(StandardCharsets.UTF_8))
    }
}

android {
    namespace = "de.perfect.weddingplanner"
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
        applicationId = "de.perfect.weddingplanner"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            storeFile = keystoreProperties["storeFile"]?.let { file(it) } ?: file("default.keystore")
            storePassword = keystoreProperties["storePassword"] as String
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
        }
    }
    buildTypes {
        debug {
            signingConfig = signingConfigs.getByName("release")
        }
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }

    flavorDimensions += "flavour"
    productFlavors {
        create("dev") {
            dimension = "flavour"
            resValue("string", "app_name", "Wedding")
            resValue("string", "schema", "https")
            resValue("string", "host", "perfectweddingplanner.de")
        }
        create("uat") {
            dimension = "flavour"
            resValue("string", "app_name", "Wedding")
            resValue("string", "schema", "https")
            resValue("string", "host", "perfectweddingplanner.de")
        }
        create("prod") {
            dimension = "flavour"
            resValue("string", "app_name", "Wedding")
            resValue("string", "schema", "https")
            resValue("string", "host", "perfectweddingplanner.de")
        }
    }
}

flutter {
    source = "../.."
}
