@echo off
REM Android Project Structure Creator for Triplee
REM This script creates the complete Android project directory structure and files

setlocal enabledelayedexpansion

cd /d "c:\Users\roaha\OneDrive\Desktop\Massive Projects\Triplee"

echo Creating Android Project Structure...
echo.

REM Create all directories
echo Creating directories...
if not exist "android" mkdir android
if not exist "android\app" mkdir android\app
if not exist "android\app\src" mkdir android\app\src
if not exist "android\app\src\main" mkdir android\app\src\main
if not exist "android\app\src\main\res" mkdir android\app\src\main\res
if not exist "android\app\src\main\res\values" mkdir android\app\src\main\res\values
if not exist "android\app\src\test" mkdir android\app\src\test
if not exist "android\gradle" mkdir android\gradle
if not exist "android\gradle\wrapper" mkdir android\gradle\wrapper

echo ✓ Directories created

REM Create settings.gradle.kts
(
    echo pluginManagement {
    echo     repositories {
    echo         gradlePluginPortal^(^)
    echo         google^(^)
    echo         mavenCentral^(^)
    echo     }
    echo }
    echo.
    echo dependencyResolutionManagement {
    echo     repositoriesMode.set^(RepositoriesMode.FAIL_ON_PROJECT_REPOS^)
    echo     repositories {
    echo         google^(^)
    echo         mavenCentral^(^)
    echo     }
    echo }
    echo.
    echo rootProject.name = "Triplee"
    echo include^(":app"^)
) > android\settings.gradle.kts
echo ✓ Created: settings.gradle.kts

REM Create build.gradle.kts
(
    echo plugins {
    echo     id^("com.android.application"^) version "8.1.0" apply false
    echo     id^("com.android.library"^) version "8.1.0" apply false
    echo     kotlin^("android"^) version "1.9.0" apply false
    echo }
    echo.
    echo tasks.register^("clean", Delete::class^) {
    echo     delete^(rootProject.buildDir^)
    echo }
) > android\build.gradle.kts
echo ✓ Created: build.gradle.kts

REM Create app/build.gradle.kts
(
    echo plugins {
    echo     id^("com.android.application"^)
    echo     kotlin^("android"^)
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
    echo             proguardFiles^(
    echo                 getDefaultProguardFile^("proguard-android-optimize.txt"^),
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
    echo     implementation^("androidx.appcompat:appcompat:1.6.1"^)
    echo     implementation^("com.google.android.material:material:1.9.0"^)
    echo     implementation^("androidx.constraintlayout:constraintlayout:2.1.4"^)
    echo.
    echo     testImplementation^("junit:junit:4.13.2"^)
    echo     androidTestImplementation^("androidx.test.ext:junit:1.1.5"^)
    echo     androidTestImplementation^("androidx.test.espresso:espresso-core:3.5.1"^)
    echo }
) > android\app\build.gradle.kts
echo ✓ Created: app/build.gradle.kts

REM Create AndroidManifest.xml
(
    echo ^<?xml version="1.0" encoding="utf-8"?^>
    echo ^<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    echo     xmlns:tools="http://schemas.android.com/tools"^>
    echo.
    echo     ^<uses-permission android:name="android.permission.INTERNET" /^>
    echo.
    echo     ^<application
    echo         android:allowBackup="true"
    echo         android:dataExtractionRules="@xml/data_extraction_rules"
    echo         android:fullBackupContent="@xml/backup_rules"
    echo         android:icon="@mipmap/ic_launcher"
    echo         android:label="@string/app_name"
    echo         android:supportsRtl="true"
    echo         android:theme="@style/Theme.Triplee"
    echo         tools:targetApi="31"^>
    echo.
    echo         ^<activity
    echo             android:name=".MainActivity"
    echo             android:exported="true"^>
    echo             ^<intent-filter^>
    echo                 ^<action android:name="android.intent.action.MAIN" /^>
    echo                 ^<category android:name="android.intent.category.LAUNCHER" /^>
    echo             ^</intent-filter^>
    echo         ^</activity^>
    echo.
    echo     ^</application^>
    echo.
    echo ^</manifest^>
) > android\app\src\main\AndroidManifest.xml
echo ✓ Created: AndroidManifest.xml

REM Create strings.xml
(
    echo ^<?xml version="1.0" encoding="utf-8"?^>
    echo ^<resources^>
    echo     ^<string name="app_name"^>Triplee^</string^>
    echo     ^<string name="hello_world"^>Hello World!^</string^>
    echo     ^<string name="action_settings"^>Settings^</string^>
    echo ^</resources^>
) > android\app\src\main\res\values\strings.xml
echo ✓ Created: strings.xml

REM Create themes.xml
(
    echo ^<?xml version="1.0" encoding="utf-8"?^>
    echo ^<resources^>
    echo     ^<!-- Base application theme. --^>
    echo     ^<style name="Theme.Triplee" parent="Theme.MaterialComponents.DayNight.DarkActionBar"^>
    echo         ^<!-- Primary brand color. --^>
    echo         ^<item name="colorPrimary"^>@color/primary_color^</item^>
    echo         ^<item name="colorPrimaryVariant"^>@color/primary_dark_color^</item^>
    echo         ^<item name="colorSecondary"^>@color/secondary_color^</item^>
    echo         ^<item name="colorSecondaryVariant"^>@color/secondary_dark_color^</item^>
    echo         ^<item name="colorError"^>@color/error_color^</item^>
    echo         ^<!-- Customize your theme here. --^>
    echo     ^</style^>
    echo ^</resources^>
) > android\app\src\main\res\values\themes.xml
echo ✓ Created: themes.xml

REM Create colors.xml
(
    echo ^<?xml version="1.0" encoding="utf-8"?^>
    echo ^<resources^>
    echo     ^<color name="primary_color"^>#3F51B5^</color^>
    echo     ^<color name="primary_dark_color"^>#303F9F^</color^>
    echo     ^<color name="primary_light_color"^>#C5CAE9^</color^>
    echo     ^<color name="accent_color"^>#FF4081^</color^>
    echo     ^<color name="secondary_color"^>#FFC107^</color^>
    echo     ^<color name="secondary_dark_color"^>#FFA000^</color^>
    echo     ^<color name="error_color"^>#F44336^</color^>
    echo     ^<color name="white"^>#FFFFFF^</color^>
    echo     ^<color name="black"^>#000000^</color^>
    echo     ^<color name="text_primary"^>#212121^</color^>
    echo     ^<color name="text_secondary"^>#757575^</color^>
    echo     ^<color name="divider_color"^>#BDBDBD^</color^>
    echo ^</resources^>
) > android\app\src\main\res\values\colors.xml
echo ✓ Created: colors.xml

REM Create proguard-rules.pro
(
    echo # Add project specific ProGuard rules here.
    echo # You can control the set of applied configuration files using the
    echo # proguardFiles setting in build.gradle.kts.
    echo #
    echo # For more details, see
    echo #   http://developer.android.com/guide/developing/tools/proguard.html
    echo.
    echo # If your project uses WebView with JS, uncomment the following
    echo # and specify the fully qualified class name to the JavaScript interface
    echo # class:
    echo #-keepclassmembers class fqcn.of.javascript.interface.for.webview {
    echo #   public *;
    echo #}
    echo.
    echo # Uncomment this to preserve the line number information for
    echo # debugging stack traces.
    echo #-keepattributes SourceFile,LineNumberTable
    echo.
    echo # If you keep the line number information, uncomment this to
    echo # hide the original source file name.
    echo #-renamesourcefileattribute SourceFile
    echo.
    echo # Keep all classes and methods from support library
    echo -keep class androidx.** { *; }
    echo -keep interface androidx.** { *; }
    echo.
    echo # Keep all enums
    echo -keepclassmembers enum * {
    echo     public static **[] values^(^);
    echo     public static ** valueOf^(java.lang.String^);
    echo }
) > android\app\proguard-rules.pro
echo ✓ Created: proguard-rules.pro

echo.
echo ============================================
echo ✅ Android project structure created successfully!
echo ============================================
echo Location: c:\Users\roaha\OneDrive\Desktop\Massive Projects\Triplee\android
echo.
echo Files and Directories Created:
echo   • android\
echo   • android\settings.gradle.kts
echo   • android\build.gradle.kts
echo   • android\app\build.gradle.kts
echo   • android\app\src\main\AndroidManifest.xml
echo   • android\app\src\main\res\values\strings.xml
echo   • android\app\src\main\res\values\themes.xml
echo   • android\app\src\main\res\values\colors.xml
echo   • android\app\proguard-rules.pro
echo   • android\app\src\test\
echo   • android\gradle\wrapper\
echo.
pause
