#!/bin/bash

# COMPLETE RESET & REBUILD - StudentHub Flutter App
# This will ensure fresh build without any cache

echo "🧹 COMPLETE CLEAN & REBUILD - StudentHub App"
echo "============================================="
echo ""

APP_DIR="/home/fawwazmw/Documents/fwzdev/studenthub/studenthub_app"

cd "$APP_DIR" || exit 1

# 1. Uninstall app from device
echo "1️⃣  Uninstalling old app from device..."
adb uninstall com.example.studenthub_app 2>/dev/null
echo "   ✅ Done"
echo ""

# 2. Stop any Flutter processes
echo "2️⃣  Stopping Flutter processes..."
pkill -f flutter 2>/dev/null
pkill -f dart 2>/dev/null
sleep 2
echo "   ✅ Done"
echo ""

# 3. Deep clean
echo "3️⃣  Deep cleaning Flutter project..."
flutter clean
rm -rf build/
rm -rf .dart_tool/build/
rm -rf .dart_tool/flutter_build/
rm -rf android/app/build/
rm -rf ios/build/
rm -rf .flutter-plugins
rm -rf .flutter-plugins-dependencies
echo "   ✅ Done"
echo ""

# 4. Verify config
echo "4️⃣  Verifying backend URL configuration..."
URL_CHECK=$(grep "studenthub-api.fwzdev.site" lib/main/app_env.dart)
if [ -z "$URL_CHECK" ]; then
    echo "   ❌ ERROR: Cloudflare URL not found in config!"
    echo "   Please run: grep fwzdev.site lib/main/app_env.dart"
    exit 1
fi
echo "   ✅ Config correct: Using Cloudflare Tunnel"
echo ""

# 5. Get dependencies
echo "5️⃣  Getting Flutter dependencies..."
flutter pub get
echo "   ✅ Done"
echo ""

# 6. Verify backend is accessible
echo "6️⃣  Verifying backend accessibility..."
HEALTH_CHECK=$(curl -s https://studenthub-api.fwzdev.site/health | grep "OK")
if [ -z "$HEALTH_CHECK" ]; then
    echo "   ❌ WARNING: Backend not accessible!"
    echo "   Make sure backend & tunnel are running:"
    echo "      Terminal 1: cd studenthub-api && npm run dev"
    echo "      Terminal 2: cloudflared tunnel run studenthub-api"
    echo ""
    read -p "   Continue anyway? (y/n): " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "   ✅ Backend is accessible"
fi
echo ""

# 7. Build and install
echo "7️⃣  Building and installing app..."
echo "   This may take 2-3 minutes..."
echo ""
flutter run --verbose

echo ""
echo "============================================="
echo "✅ REBUILD COMPLETE!"
echo "============================================="
echo ""
echo "📝 Testing Instructions:"
echo "   1. App should open to Splash Screen"
echo "   2. Then navigate to Login Screen (NOT Dashboard!)"
echo "   3. Click 'Sign Up' and register new user"
echo "   4. Watch backend terminal for logs"
echo ""
echo "Expected backend logs:"
echo "   [info]: Incoming request {\"method\":\"POST\",\"url\":\"/api/auth/register\"}"
echo "   [info]: User registered successfully"
echo ""
echo "If logs appear = SUCCESS! ✅"
echo "If no logs = Share flutter run output for debugging"
echo ""
