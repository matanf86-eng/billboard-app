#!/bin/bash

echo "🚀 Billboard App - Quick Start Script"
echo "======================================"
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed!"
    echo "📦 Please install Flutter first:"
    echo "   https://docs.flutter.dev/get-started/install"
    exit 1
fi

echo "✅ Flutter found!"
flutter --version
echo ""

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully!"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

echo ""
echo "🔍 Checking for available devices..."
flutter devices

echo ""
echo "🎯 To run the app:"
echo "   flutter run"
echo ""
echo "🏗️ To build APK:"
echo "   flutter build apk --release"
echo ""
echo "📱 To build for iOS:"
echo "   flutter build ios --release"
echo ""
echo "✨ Happy coding!"
