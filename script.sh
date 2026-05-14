#!/bin/bash

# Step 1: Run flutter clean
echo "Running flutter clean..."
flutter clean

# Step 2: Run flutter pub get
echo "Running flutter pub get..."
flutter pub get

Step 3: Delete all .g.dart and .freezed.dart files
echo "Deleting .g.dart and .freezed.dart files..."
find . -name "*.g.dart" -delete
find . -name "*.freezed.dart" -delete

# Step 4: Run buildrunner
echo "Running buildrunner..."
dart run build_runner build --delete-conflicting-outputs

# Step 5: Check if the 'build' parameter is passed and run flutter build apk
if [ "$1" == "build" ]; then
  echo "Building APK in release mode..."
  flutter build apk --release
else
  echo "Skipping APK build..."
fi
