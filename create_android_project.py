#!/usr/bin/env python3
import os
import sys

# Base path
base_path = r"c:\Users\roaha\OneDrive\Desktop\Massive Projects\Triplee"

# Create directory structure
directories = [
    r"android\app\src\main\res\values",
    r"android\app\src\test",
    r"android\gradle\wrapper",
]

print("Creating directories...")
for directory in directories:
    full_path = os.path.join(base_path, directory)
    os.makedirs(full_path, exist_ok=True)
    print(f"✓ Created: {directory}")

# settings.gradle.kts
settings_gradle = """pluginManagement {
    repositories {
        gradlePluginPortal()
        google()
        mavenCentral()
    }
}

dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "Triplee"
include(":app")
"""

with open(os.path.join(base_path, r"android\settings.gradle.kts"), "w") as f:
    f.write(settings_gradle)
print("✓ Created: settings.gradle.kts")

# build.gradle.kts
build_gradle = """plugins {
    id("com.android.application") version "8.1.0" apply false
    id("com.android.library") version "8.1.0" apply false
    kotlin("android") version "1.9.0" apply false
}

tasks.register("clean", Delete::class) {
    delete(rootProject.buildDir)
}
"""

with open(os.path.join(base_path, r"android\build.gradle.kts"), "w") as f:
    f.write(build_gradle)
print("✓ Created: build.gradle.kts")

# app/build.gradle.kts
app_build_gradle = """plugins {
    id("com.android.application")
    kotlin("android")
}

android {
    namespace = "com.triplee.app"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.triplee.app"
        minSdk = 24
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"

        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
    }
    kotlinOptions {
        jvmTarget = "1.8"
    }
    buildFeatures {
        compose = false
    }
}

dependencies {
    implementation("androidx.appcompat:appcompat:1.6.1")
    implementation("com.google.android.material:material:1.9.0")
    implementation("androidx.constraintlayout:constraintlayout:2.1.4")
    
    testImplementation("junit:junit:4.13.2")
    androidTestImplementation("androidx.test.ext:junit:1.1.5")
    androidTestImplementation("androidx.test.espresso:espresso-core:3.5.1")
}
"""

with open(os.path.join(base_path, r"android\app\build.gradle.kts"), "w") as f:
    f.write(app_build_gradle)
print("✓ Created: app/build.gradle.kts")

# AndroidManifest.xml
manifest_xml = """<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:tools="http://schemas.android.com/tools">

    <uses-permission android:name="android.permission.INTERNET" />

    <application
        android:allowBackup="true"
        android:dataExtractionRules="@xml/data_extraction_rules"
        android:fullBackupContent="@xml/backup_rules"
        android:icon="@mipmap/ic_launcher"
        android:label="@string/app_name"
        android:supportsRtl="true"
        android:theme="@style/Theme.Triplee"
        tools:targetApi="31">

        <activity
            android:name=".MainActivity"
            android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>

    </application>

</manifest>
"""

with open(os.path.join(base_path, r"android\app\src\main\AndroidManifest.xml"), "w") as f:
    f.write(manifest_xml)
print("✓ Created: AndroidManifest.xml")

# strings.xml
strings_xml = """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">Triplee</string>
    <string name="hello_world">Hello World!</string>
    <string name="action_settings">Settings</string>
</resources>
"""

with open(os.path.join(base_path, r"android\app\src\main\res\values\strings.xml"), "w") as f:
    f.write(strings_xml)
print("✓ Created: strings.xml")

# themes.xml
themes_xml = """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <!-- Base application theme. -->
    <style name="Theme.Triplee" parent="Theme.MaterialComponents.DayNight.DarkActionBar">
        <!-- Primary brand color. -->
        <item name="colorPrimary">@color/primary_color</item>
        <item name="colorPrimaryVariant">@color/primary_dark_color</item>
        <item name="colorSecondary">@color/secondary_color</item>
        <item name="colorSecondaryVariant">@color/secondary_dark_color</item>
        <item name="colorError">@color/error_color</item>
        <!-- Customize your theme here. -->
    </style>
</resources>
"""

with open(os.path.join(base_path, r"android\app\src\main\res\values\themes.xml"), "w") as f:
    f.write(themes_xml)
print("✓ Created: themes.xml")

# colors.xml
colors_xml = """<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="primary_color">#3F51B5</color>
    <color name="primary_dark_color">#303F9F</color>
    <color name="primary_light_color">#C5CAE9</color>
    <color name="accent_color">#FF4081</color>
    <color name="secondary_color">#FFC107</color>
    <color name="secondary_dark_color">#FFA000</color>
    <color name="error_color">#F44336</color>
    <color name="white">#FFFFFF</color>
    <color name="black">#000000</color>
    <color name="text_primary">#212121</color>
    <color name="text_secondary">#757575</color>
    <color name="divider_color">#BDBDBD</color>
</resources>
"""

with open(os.path.join(base_path, r"android\app\src\main\res\values\colors.xml"), "w") as f:
    f.write(colors_xml)
print("✓ Created: colors.xml")

# proguard-rules.pro
proguard_rules = """# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.kts.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# Keep all classes and methods from support library
-keep class androidx.** { *; }
-keep interface androidx.** { *; }

# Keep all enums
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
"""

with open(os.path.join(base_path, r"android\app\proguard-rules.pro"), "w") as f:
    f.write(proguard_rules)
print("✓ Created: proguard-rules.pro")

print("\n✅ Android project structure created successfully!")
print(f"Location: {base_path}\\android")
