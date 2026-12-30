plugins {
    alias(libs.plugins.android.application)
}

android {
    namespace = "com.thunder.setupwizard"
    compileSdk {
        version = release(37)
    }

    defaultConfig {
        applicationId = "com.thunder.setupwizard"
        minSdk = 36
        targetSdk = 37
        versionCode = 1
        versionName = "0.1"
    }

    signingConfigs {
        // fixed test key, so that "adb install -r" keeps working between CI builds
        create("thunderTest") {
            storeFile = file("thunder-test.jks")
            storePassword = "thunder"
            keyAlias = "thunder"
            keyPassword = "thunder"
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("thunderTest")
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    lint {
        abortOnError = false
        checkReleaseBuilds = false
    }
}
