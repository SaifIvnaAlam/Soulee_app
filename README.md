# Soulee App


## Debug Build
``` flutter build apk --debug -t ./lib/main.dart```


# 🚀 Flutter Flavor-Based Launch Configurations

This project uses **Flutter flavors** (e.g., `dev`, `prod`) to support separate environments for development, production, and profiling. This setup allows you to run your Flutter app in different configurations directly from **Visual Studio Code**.

---

## 📁 Setup Overview

The `.vscode/launch.json` file is configured with multiple launch modes:

- `Flutter Dev` – Debug mode using `main_dev.dart`
- `Flutter Prod` – Release mode using `main_prod.dart`
- `Flutter Profile (Dev)` – Profile mode using `main_dev.dart`
- `Flutter Profile (Prod)` – Profile mode using `main_prod.dart`

---

## 🧠 Requirements

Ensure your Flutter project contains:

- `lib/main_dev.dart` – Entry point for development flavor
- `lib/main_prod.dart` – Entry point for production flavor

You should also configure flavor-specific logic using an `AppConfig` singleton or similar pattern.

---

## 🧪 Environment Configuration for Flutter (VS Code)

To run your Flutter app in different environments (e.g., `dev`, `prod`), you can use VS Code's launch configurations.

### 🔧 VS Code Launch Configuration

Add this to your `.vscode/launch.json`:

```json
{
  "configurations": [
    {
      "name": "Flutter (lib/main_dev.dart)",
      "type": "dart",
      "request": "launch",
      "program": "lib/main_dev.dart"
    },
    {
      "name": "Flutter (lib/main_prod.dart)",
      "type": "dart",
      "request": "launch",
      "program": "lib/main_prod.dart"
    }
  ]
}

```
# Build Runner

```
flutter packages pub run build_runner watch --delete-conflicting-outputs

```

# Build for playstore

```
flutter build appbundle --release

```

# Make Locale Translation Files

```
dart run auto_translator
flutter gen-l10n
```


## 🐞 Debug Build for Testers

This section explains how to generate and share a **debug APK** for internal testing or development use.

---

### ✅ 1. Build a Debug APK

Run the following command in your Flutter project root:

```bash
flutter build apk --debug

```