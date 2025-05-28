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

## 🛠 Configurations

Your `.vscode/launch.json` should include:

```json
{
  "version": "0.1.0",
  "configurations": [
    {
      "name": "Flutter Dev",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_dev.dart",
      "args": ["--flavor", "dev"],
      "flutterMode": "debug"
    },
    {
      "name": "Flutter Prod",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_prod.dart",
      "args": ["--flavor", "prod"],
      "flutterMode": "release"
    },
    {
      "name": "Flutter Profile (Dev)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_dev.dart",
      "args": ["--flavor", "dev"],
      "flutterMode": "profile"
    },
    {
      "name": "Flutter Profile (Prod)",
      "request": "launch",
      "type": "dart",
      "program": "lib/main_prod.dart",
      "args": ["--flavor", "prod"],
      "flutterMode": "profile"
    }
  ]
}

# Build Runner
`````flutter packages pub run build_runner watch --delete-conflicting-outputs`````