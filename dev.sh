#!/bin/bash

# Billboard App - Development Helper Script
# ==========================================

show_menu() {
    echo ""
    echo "🎨 Billboard App - Development Menu"
    echo "===================================="
    echo ""
    echo "1. 🚀 Run app (debug mode)"
    echo "2. 📱 Run on specific device"
    echo "3. 🧹 Clean project"
    echo "4. 📦 Get dependencies"
    echo "5. 🔍 Check devices"
    echo "6. 🏗️ Build APK (release)"
    echo "7. 📊 Analyze code"
    echo "8. 🧪 Run tests"
    echo "9. 📖 View docs"
    echo "0. 🚪 Exit"
    echo ""
    read -p "Choose an option: " choice
    echo ""
}

run_app() {
    echo "🚀 Running app in debug mode..."
    flutter run
}

run_on_device() {
    echo "📱 Available devices:"
    flutter devices
    echo ""
    read -p "Enter device ID: " device_id
    flutter run -d "$device_id"
}

clean_project() {
    echo "🧹 Cleaning project..."
    flutter clean
    echo "✅ Project cleaned!"
}

get_deps() {
    echo "📦 Getting dependencies..."
    flutter pub get
    echo "✅ Dependencies updated!"
}

check_devices() {
    echo "🔍 Available devices:"
    flutter devices
}

build_apk() {
    echo "🏗️ Building APK (release)..."
    flutter build apk --release
    echo ""
    echo "✅ APK built successfully!"
    echo "📍 Location: build/app/outputs/flutter-apk/app-release.apk"
}

analyze_code() {
    echo "📊 Analyzing code..."
    flutter analyze
}

run_tests() {
    echo "🧪 Running tests..."
    flutter test
}

view_docs() {
    echo "📖 Available documentation:"
    echo "   - README.md"
    echo "   - SETUP_GUIDE.md"
    echo "   - TECHNICAL_DOCS.md"
    echo ""
    read -p "Open which file? (1-3): " doc_choice
    case $doc_choice in
        1) cat README.md | less ;;
        2) cat SETUP_GUIDE.md | less ;;
        3) cat TECHNICAL_DOCS.md | less ;;
        *) echo "Invalid choice" ;;
    esac
}

# Main loop
while true; do
    show_menu
    case $choice in
        1) run_app ;;
        2) run_on_device ;;
        3) clean_project ;;
        4) get_deps ;;
        5) check_devices ;;
        6) build_apk ;;
        7) analyze_code ;;
        8) run_tests ;;
        9) view_docs ;;
        0) echo "👋 Goodbye!"; exit 0 ;;
        *) echo "❌ Invalid option" ;;
    esac
    
    echo ""
    read -p "Press Enter to continue..."
done
