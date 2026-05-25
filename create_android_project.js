const fs = require('fs');
const path = require('path');

const basePath = `c:\\Users\\roaha\\OneDrive\\Desktop\\Massive Projects\\Triplee`;

// Create directories
const directories = [
    path.join(basePath, 'android\\app\\src\\main\\res\\values'),
    path.join(basePath, 'android\\app\\src\\test'),
    path.join(basePath, 'android\\gradle\\wrapper'),
];

console.log('Creating directories...');
directories.forEach(dir => {
    if (!fs.existsSync(dir)) {
        fs.mkdirSync(dir, { recursive: true });
        console.log(`✓ Created: ${dir.replace(basePath, '')}`);
    }
});

// settings.gradle.kts
const settingsGradle = `pluginManagement {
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
`;

fs.writeFileSync(path.join(basePath, 'android\\settings.gradle.kts'), settingsGradle);
console.log('✓ Created: settings.gradle.kts');

// build.gradle.kts
const buildGradle = `plugins {
    id("com.android.application") version "8.1.0" apply false
    id("com.android.library") version "8.1.0" apply false
    kotlin("android") version "1.9.0" apply false
}

tasks.register("clean", Delete::class) {
    delete(rootProject.buildDir)
}
`;

fs.writeFileSync(path.join(basePath, 'android\\build.gradle.kts'), buildGradle);
console.log('✓ Created: build.gradle.kts');

// app/build.gradle.kts
const appBuildGradle = `plugins {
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
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\build.gradle.kts'), appBuildGradle);
console.log('✓ Created: app/build.gradle.kts');

// AndroidManifest.xml
const manifestXml = `<?xml version="1.0" encoding="utf-8"?>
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
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\src\\main\\AndroidManifest.xml'), manifestXml);
console.log('✓ Created: AndroidManifest.xml');

// strings.xml
const stringsXml = `<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="app_name">Triplee</string>
    <string name="hello_world">Hello World!</string>
    <string name="action_settings">Settings</string>
</resources>
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\src\\main\\res\\values\\strings.xml'), stringsXml);
console.log('✓ Created: strings.xml');

// themes.xml
const themesXml = `<?xml version="1.0" encoding="utf-8"?>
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
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\src\\main\\res\\values\\themes.xml'), themesXml);
console.log('✓ Created: themes.xml');

// colors.xml
const colorsXml = `<?xml version="1.0" encoding="utf-8"?>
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
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\src\\main\\res\\values\\colors.xml'), colorsXml);
console.log('✓ Created: colors.xml');

// proguard-rules.pro
const proguardRules = `# Add project specific ProGuard rules here.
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
`;

fs.writeFileSync(path.join(basePath, 'android\\app\\proguard-rules.pro'), proguardRules);
console.log('✓ Created: proguard-rules.pro');

console.log('\\n✅ Android project structure created successfully!');
console.log(`Location: ${basePath}\\android`);
