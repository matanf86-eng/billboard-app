# 📱 Billboard App - מדריך מהיר

## 🚀 התחלה מהירה

```bash
# 1. התקן dependencies
flutter pub get

# 2. הרץ את האפליקציה
flutter run

# 3. או השתמש בסקריפט
./start.sh
```

## 🎯 שימוש באפליקציה

### מסך עריכה:
1. הזן טקסט
2. בחר צבעים (רקע + טקסט)
3. הוסף אימוג'ים (אופציונלי)
4. התאם גודל ומהירות
5. בחר כיוון גלילה
6. לחץ ▶ Play

### מסך תצוגה:
- הטקסט רץ אוטומטית
- גע בכל מקום לצאת
- או swipe למטה

## 📋 פקודות שימושיות

```bash
# הרצה
flutter run                    # debug mode
flutter run --release          # release mode
flutter run -d <device-id>     # מכשיר ספציפי

# בניה
flutter build apk              # Android APK
flutter build appbundle        # App Bundle
flutter build ios              # iOS

# תחזוקה
flutter clean                  # נקה build
flutter pub get                # עדכן packages
flutter analyze                # בדוק קוד
flutter doctor                 # בדוק התקנה

# Hot reload (בזמן הרצה)
r                              # Hot reload
R                              # Hot restart
q                              # יציאה
```

## 🎨 התאמות מהירות

### שינוי טקסט ברירת מחדל:
```dart
// lib/models/billboard_config.dart
text: 'הטקסט שלך כאן',
```

### הוספת preset נוסף:
```dart
// lib/widgets/preset_buttons.dart
{'text': 'ההודעה שלך', 'icon': Icons.icon, 'color': Colors.color},
```

### שינוי צבעים בפלטה:
```dart
// lib/widgets/color_picker_button.dart
static const List<Color> _colorPalette = [
  Colors.yourColor,
  // ...
];
```

### הוספת אימוג'ים:
```dart
// lib/widgets/emoji_selector.dart
static const List<String> _emojis = [
  '🆕', // האימוג'י החדש שלך
  // ...
];
```

## 🔧 פתרון בעיות מהיר

### אין מכשירים
```bash
flutter devices
# אם ריק - הפעל אמולטור או חבר מכשיר
```

### שגיאות build
```bash
flutter clean
flutter pub get
flutter run
```

### בעיות Android
```bash
flutter doctor --android-licenses
# לחץ y על הכל
```

### בעיות iOS
```bash
cd ios
pod install
cd ..
flutter run
```

## 📁 מבנה קבצים חשוב

```
lib/
├── main.dart              # נקודת כניסה
├── models/
│   └── billboard_config   # הגדרות
├── screens/
│   ├── editor_screen      # עריכה
│   └── display_screen     # תצוגה
└── widgets/               # רכיבים
```

## 🎓 למידה מהירה

- **Stateful vs Stateless**: Editor הוא Stateful, Preview הוא Stateless
- **Animation**: ScrollingText משתמש ב-AnimationController
- **Navigation**: push/pop בין מסכים
- **State Management**: setState למצב מקומי

## 💡 טיפים

1. **Hot Reload**: לחץ `r` לרענן בלי להפסיק
2. **Debug**: השתמש ב-print() או debugger
3. **Performance**: השתמש ב-const constructors
4. **RTL**: כל הטקסטים כבר מוגדרים RTL

## 📞 עזרה

- [Flutter Docs](https://docs.flutter.dev/)
- [Dart Docs](https://dart.dev/)
- ראה README.md למידע מפורט
- ראה TECHNICAL_DOCS.md לפרטים טכניים

---

**הכל מוכן! תתחיל לעבוד! 🚀**
