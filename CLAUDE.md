# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A minimal Flutter app that displays a live image from a remote URL (`http://119.110.213.190/rid/showGIF.php`) and auto-refreshes it every 5 seconds using a cache-busting timestamp query parameter (`?t=<epoch_ms>`). Error messages are displayed in Thai when the image fails to load.

## Common Commands

```bash
# Get dependencies
flutter pub get

# Run the app (choose a target device)
flutter run

# Run on a specific device
flutter run -d <device-id>   # e.g. chrome, linux, android emulator id

# List available devices
flutter devices

# Build
flutter build apk            # Android APK
flutter build web            # Web

# Run tests
flutter test

# Run a single test file
flutter test test/path/to_test.dart

# Analyze code
flutter analyze

# Format code
dart format lib/
```

## Architecture

The entire app lives in `lib/main.dart` as three classes:

- **`MyApp`** — `StatelessWidget` root; wraps `MaterialApp` with `LiveImagePage` as home.
- **`LiveImagePage`** — `StatefulWidget` shell.
- **`_LiveImagePageState`** — owns a `Timer` that fires every 5 seconds and calls `_reloadImage()`, which forces Flutter to fetch a fresh network image by appending a new timestamp to the URL. The `ValueKey(currentUrl)` on the `Image.network` widget ensures Flutter treats each refresh as a new widget, bypassing its internal image cache. `gaplessPlayback: true` prevents flickering between loads.

There are no external pub dependencies — only the Flutter SDK itself (`pubspec.yaml` has `publish_to: 'none'`, SDK constraint `>=3.0.0 <4.0.0`).

## Key Implementation Detail

The cache-busting pattern (`'$imageUrl?t=${DateTime.now().millisecondsSinceEpoch}'`) combined with `key: ValueKey(currentUrl)` is intentional — removing either breaks live refresh. The `gaplessPlayback: true` flag is also load-bearing for a smooth display.
