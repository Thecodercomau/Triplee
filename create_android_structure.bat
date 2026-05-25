@echo off
setlocal enabledelayedexpansion

REM Create directories
mkdir "android\app\src\main\res\values" 2>nul
mkdir "android\app\src\test" 2>nul
mkdir "android\gradle\wrapper" 2>nul

echo ✓ Directories created

REM Create settings.gradle.kts
(
echo pluginManagement {
echo     repositories {
echo         gradlePluginPortal(^)
echo         google(^)
echo         mavenCentral(^)
echo     }
echo }
echo.
echo dependencyResolutionManagement {
echo     repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS^)
echo     repositories {
echo         google(^)
echo         mavenCentral(^)
echo     }
echo }
echo.
echo rootProject.name = "Triplee"
echo include(":app"^)
) > "android\settings.gradle.kts"
echo ✓ Created: settings.gradle.kts

REM Create build.gradle.kts
(
echo plugins {
echo     id("com.android.application"^) version "8.1.0" apply false
echo     id("com.android.library"^) version "8.1.0" apply false
echo     kotlin("android"^) version "1.9.0" apply false
echo }
echo.
echo tasks.register("clean", Delete::class^) {
echo     delete(rootProject.buildDir^)
echo }
) > "android\build.gradle.kts"
echo ✓ Created: build.gradle.kts

REM Create app/build.gradle.kts
(
echo plugins {
echo     id("com.android.application"^)
echo     kotlin("android"^)
echo }
echo.
echo android {
echo     namespace = "com.triplee.app"
echo     compileSdk = 34
echo.
echo     defaultConfig {
echo         applicationId = "com.triplee.app"
echo         minSdk = 24
echo         targetSdk = 34
echo         versionCode = 1
echo         versionName = "1.0"
echo.
echo         testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
echo     }
echo.
echo     buildTypes {
echo         release {
echo             isMinifyEnabled = false
echo             proguardFiles(
echo                 getDefaultProguardFile("proguard-android-optimize.txt"^),
echo                 "proguard-rules.pro"
echo             ^)
echo         }
echo     }
echo     compileOptions {
echo         sourceCompatibility = JavaVersion.VERSION_1_8
echo         targetCompatibility = JavaVersion.VERSION_1_8
echo     }
echo     kotlinOptions {
echo         jvmTarget = "1.8"
echo     }
echo     buildFeatures {
echo         compose = false
echo     }
echo }
echo.
echo dependencies {
echo     implementation("androidx.appcompat:appcompat:1.6.1"^)
echo     implementation("com.google.android.material:material:1.9.0"^)
echo     implementation("androidx.constraintlayout:constraintlayout:2.1.4"^)
echo.
echo     testImplementation("junit:junit:4.13.2"^)
echo     androidTestImplementation("androidx.test.ext:junit:1.1.5"^)
echo     androidTestImplementation("androidx.test.espresso:espresso-core:3.5.1"^)
echo }
) > "android\app\build.gradle.kts"
echo ✓ Created: app/build.gradle.kts

echo.
echo Android project structure created successfully!
