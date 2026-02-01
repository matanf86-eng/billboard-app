# 🚀 הוראות התקנה והפעלה מפורטות

## 📋 דרישות מקדימות

### 1. התקן את Flutter
אם עדיין לא התקנת Flutter:

**Windows:**
```bash
# הורד את Flutter SDK מהאתר הרשמי:
# https://docs.flutter.dev/get-started/install/windows

# הוסף את Flutter ל-PATH
```

**macOS:**
```bash
# באמצעות Homebrew:
brew install --cask flutter

# או הורד ידנית מ:
# https://docs.flutter.dev/get-started/install/macos
```

**Linux:**
```bash
# הורד מהאתר הרשמי:
# https://docs.flutter.dev/get-started/install/linux
```

### 2. בדוק את ההתקנה
```bash
flutter doctor
```

אמור לראות ✓ ליד Flutter, Android toolchain, ו-IDE plugins.

### 3. התקן Android Studio או Xcode

**Android:**
- הורד Android Studio: https://developer.android.com/studio
- התקן Android SDK
- צור Android Virtual Device (AVD)

**iOS (רק macOS):**
- הורד Xcode מ-App Store
- התקן Command Line Tools
- צור iOS Simulator

## 📱 הפעלת האפליקציה

### שלב 1: העתק את הקבצים
```bash
# אם הקוד נמצא ב-/home/claude/billboard_app
cd /home/claude/billboard_app
```

### שלב 2: התקן Dependencies
```bash
flutter pub get
```

### שלב 3: בדוק מכשירים זמינים
```bash
flutter devices
```

אמור לראות רשימת מכשירים/אמולטורים זמינים.

### שלב 4: הרץ את האפליקציה

**על אמולטור Android:**
```bash
# הפעל אמולטור ב-Android Studio
# ואז:
flutter run
```

**על מכשיר Android פיזי:**
```bash
# 1. הפעל USB Debugging במכשיר
# 2. חבר את המכשיר למחשב
# 3. הרץ:
flutter run
```

**על iOS Simulator:**
```bash
# הפעל simulator:
open -a Simulator

# ואז:
flutter run
```

**על iPhone פיזי:**
```bash
# דורש Apple Developer Account
flutter run
```

### שלב 5: Hot Reload בזמן פיתוח
בזמן שהאפליקציה רצה, לחץ:
- `r` - Hot reload
- `R` - Hot restart
- `q` - יציאה

## 🏗️ בניית קבצי התקנה

### Android APK (Release)

**APK רגיל:**
```bash
flutter build apk --release
```
הקובץ יהיה ב:
```
build/app/outputs/flutter-apk/app-release.apk
```

**App Bundle (לפרסום ב-Play Store):**
```bash
flutter build appbundle --release
```
הקובץ יהיה ב:
```
build/app/outputs/bundle/release/app-release.aab
```

### iOS (Release)

**IPA:**
```bash
flutter build ios --release
```

אחר כך פתח ב-Xcode:
```bash
open ios/Runner.xcworkspace
```

וייצא דרך Xcode: Product → Archive

## 🎯 פתרון בעיות נפוצות

### בעיה 1: "Flutter not found"
**פתרון:**
```bash
# ודא ש-Flutter ב-PATH:
export PATH="$PATH:`pwd`/flutter/bin"

# או הוסף לקובץ .bashrc / .zshrc:
echo 'export PATH="$PATH:/path/to/flutter/bin"' >> ~/.bashrc
source ~/.bashrc
```

### בעיה 2: "No devices found"
**פתרון:**
```bash
# עבור Android:
# 1. ודא ש-USB Debugging מופעל
# 2. בדוק שהמכשיר מחובר:
adb devices

# עבור iOS:
# 1. פתח Simulator:
open -a Simulator
```

### בעיה 3: "Gradle build failed"
**פתרון:**
```bash
# נקה את ה-build:
flutter clean
flutter pub get
flutter run
```

### בעיה 4: "License not accepted"
**פתרון:**
```bash
flutter doctor --android-licenses
# לחץ 'y' על כל הרישיונות
```

### בעיה 5: "Xcode not configured"
**פתרון:**
```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch
```

## 🔧 שינויים והתאמות אישיות

### שינוי שם האפליקציה
ערוך את הקבצים הבאים:

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<application
    android:label="השם החדש"
    ...>
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>CFBundleName</key>
<string>השם החדש</string>
```

### שינוי אייקון האפליקציה

1. צור אייקון 1024x1024 px
2. השתמש ב-flutter_launcher_icons package:

```yaml
# pubspec.yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon.png"
```

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

### הוספת פונטים מותאמים

1. הוסף קבצי פונט ל-`assets/fonts/`
2. ערוך `pubspec.yaml`:

```yaml
flutter:
  fonts:
    - family: CustomFont
      fonts:
        - asset: assets/fonts/CustomFont-Regular.ttf
        - asset: assets/fonts/CustomFont-Bold.ttf
          weight: 700
```

3. שנה ב-`main.dart`:
```dart
theme: ThemeData(
  fontFamily: 'CustomFont',
  ...
)
```

## 📦 פרסום באסטורים

### Google Play Store

1. **הכן חשבון Google Developer**
   - עלות: $25 חד פעמי
   - הירשם: https://play.google.com/console

2. **צור keystore לחתימה:**
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

3. **הגדר ב-`android/key.properties`:**
```properties
storePassword=your-password
keyPassword=your-password
keyAlias=upload
storeFile=/path/to/upload-keystore.jks
```

4. **בנה App Bundle:**
```bash
flutter build appbundle --release
```

5. **העלה ל-Play Console**

### Apple App Store

1. **הכן חשבון Apple Developer**
   - עלות: $99 לשנה
   - הירשם: https://developer.apple.com

2. **הגדר ב-Xcode:**
   - Signing & Capabilities
   - בחר Team
   - Bundle Identifier ייחודי

3. **בנה ב-Xcode:**
   - Product → Archive
   - Distribute App

4. **העלה ל-App Store Connect**

## 🎓 משאבים נוספים

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)
- [Flutter Community](https://flutter.dev/community)

## 💪 בהצלחה!

עכשיו יש לך אפליקציית Billboard מדהימה מוכנה לשימוש! 🚀
