plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "de.wedding.planner.wedding_planner_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "de.wedding.planner.wedding_planner_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    flavorDimensions = ['flavour']
    productFlavors {
        dev {
            dimension 'flavour'
            resValue 'string', 'app_name', 'Perfect Wedding Planner'
        }
        uat {
            dimension 'flavour'
            resValue 'string', 'app_name', 'Perfect Wedding Planner'
        }
        prod {
            dimension 'flavour'
            resValue 'string', 'app_name', 'Perfect Wedding Planner'
        }
    }
}

flutter {
    source = "../.."
}
