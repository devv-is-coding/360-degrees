import com.google.firebase.crashlytics.buildtools.gradle.CrashlyticsExtension
import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
    // END: FlutterFire Configuration
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The agency this build is for: its app id, name and signing key (agencies/README.md).
val agency =
    Properties().apply {
        rootProject.file("agency.properties").reader(Charsets.UTF_8).use { load(it) }
    }

// The release key, in the agency's own file in android/ (gitignored; README.md, Releasing). Without
// it, as in CI, release builds are signed with the debug key: good for trying, never for customers.
val releaseKey =
    rootProject.file(agency.getProperty("signing")).takeIf { it.exists() }?.let { file ->
        Properties().apply { file.inputStream().use { load(it) } }
    }

android {
    // Where the code lives, the same for every agency. It is not the app's id.
    namespace = "world.devvtravels.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = agency.getProperty("appId")
        manifestPlaceholders["agencyLabel"] = agency.getProperty("label")
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // tool/build_release.sh builds the app for phones only. Some packages would still bring
        // their x86_64 parts, and a device that takes those finds no app beside them and crashes.
        if (providers.gradleProperty("phonesOnly").isPresent) {
            ndk {
                abiFilters.clear()
                abiFilters += listOf("armeabi-v7a", "arm64-v8a")
            }
        }
    }

    signingConfigs {
        if (releaseKey != null) {
            create("release") {
                storeFile = rootProject.file(releaseKey.getProperty("storeFile"))
                storePassword = releaseKey.getProperty("storePassword")
                keyAlias = releaseKey.getProperty("keyAlias")
                keyPassword = releaseKey.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName(if (releaseKey != null) "release" else "debug")
            // Sends the names R8 shortened to Crashlytics, so crash reports can be read. Only
            // tool/build_release.sh asks for it: other builds never reach customers.
            configure<CrashlyticsExtension> {
                mappingFileUploadEnabled = providers.gradleProperty("uploadCrashMapping").isPresent
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
