import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.firebase.crashlytics")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.soulee.app.soulee"
    compileSdk = flutter.compileSdkVersion

    // ndkVersion = flutter.ndkVersion
    // buildToolsVersion = "29.0.0"

    compileOptions {
        // Flag to enable support for the new language APIs
        isCoreLibraryDesugaringEnabled = true
        // Sets Java compatibility to Java 11
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.soulee.app.soulee"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 24
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    dependencies {
        implementation("androidx.window:window:1.0.0")
        implementation("androidx.window:window-java:1.0.0")
        coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    }


    //signingConfigs {
    //   create("release") {
     //      keyAlias = keystoreProperties["keyAlias"] as String
      //     keyPassword = keystoreProperties["keyPassword"] as String
      //     storeFile = keystoreProperties["storeFile"]?.let { file(it) }
      //     storePassword = keystoreProperties["storePassword"] as String
      // }
    //}

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now,
            // so `flutter run --release` works.
            isMinifyEnabled = false
            isShrinkResources = false
            signingConfig = signingConfigs.getByName("debug")
              proguardFiles(
            getDefaultProguardFile("proguard-android-optimize.txt"),
            file("proguard-rules.pro")
        )
        }
    }
 
    
}

flutter {
    source = "../.."
}

// java {
//     toolchain {
//         languageVersion.set(JavaLanguageVersion.of(17))
//         vendor.set(JvmVendorSpec.ADOPTOPENJDK) // or JvmVendorSpec.AZUL, JvmVendorSpec.GRAAL_VM if you want to try others
//     }
// }
dependencies {
    // Import the BoM for the Firebase platform
    implementation(platform("com.google.firebase:firebase-bom:33.15.0"))

    // Add the dependencies for the Crashlytics and Analytics libraries
    // When using the BoM, you don't specify versions in Firebase library dependencies
    implementation("com.google.firebase:firebase-crashlytics")
    implementation("com.google.firebase:firebase-analytics")
}