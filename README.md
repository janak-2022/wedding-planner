# Perfect Wedding Planner

Perfect Wedding Planner is a comprehensive mobile application designed to streamline the wedding planning process. It
offers a suite of features to manage every aspect of your wedding, including budgeting, vendor coordination, guest list
management, and event scheduling.

---

## Getting Started

This guide provides instructions for setting up and running the Perfect Wedding Planner app in development and
production environments. It covers building the app for Android and iOS with different build flavors (`dev`, `uat`,
`prod`).

---

### ✅ Prerequisites

Before starting, ensure the following are installed on your machine:

- **Flutter SDK**: [Install Flutter](https://flutter.dev/docs/get-started/install)
- **Dart SDK**: Bundled with Flutter
- **Android Studio**: [Install Android Studio](https://developer.android.com/studio)
- **Xcode** (for iOS development): [Install Xcode](https://developer.apple.com/xcode/)

---

## 🔁 Code Generation with `build_runner`

The project uses packages like `freezed` and `json_serializable`, which require code generation.

### Watch Mode (Recommended for Development)

Automatically regenerates code when files change:

```shell
  dart run build_runner watch --delete-conflicting-outputs
```

### One-Time Code Generation

Generates code once (e.g., for CI or before a build):

```shell
  dart run build_runner build --delete-conflicting-outputs
```

⚠️ Always include `--delete-conflicting-outputs` to avoid issues with outdated or conflicting generated files.

---

## Running the App

### Run in Debug or Release Mode with Flavor

1. Ensure code is generated using `build_runner` (see above).
2. Run the app in **debug mode** with a specific flavor:

   ```shell
   flutter run --debug --flavor <flavor> --dart-define-from-file=.env/<flavor>.json
   ```

3. Run the app in **release mode** with a specific flavor:

   ```shell
   flutter run --release --flavor <flavor> --dart-define-from-file=.env/<flavor>.json
   ```

---

## Building the App

### Build with the `build.sh` Script

1. Navigate to the project directory in your terminal.
2. Grant execution permissions to the `build.sh` script:

   ```shell
   chmod +x build.sh
   ```

3. Run the script:

   ```shell
   ./build.sh
   ```

   **Note**: Follow the script's prompts to complete the build process.

### Alternative Build Commands

1. **Build Android Universal APK**:

   ```shell
   flutter build apk --flavor <flavor> --dart-define-from-file=.env/<flavor>.json --release
   ```

2. **Build Android APK (Split per ABI)**:

   ```shell
   flutter build apk --split-per-abi --flavor <flavor> --dart-define-from-file=.env/<flavor>.json --release
   ```

3. **Build Android App Bundle (AAB)**:

   ```shell
   flutter build appbundle --flavor <flavor> --dart-define-from-file=.env/<flavor>.json --release
   ```

4. **Build iOS IPA**:

   ```shell
   flutter build ipa --flavor <flavor> --dart-define-from-file=.env/<flavor>.json --release
   ```

5. **Build macOS Executable**:

   ```shell
   flutter build macos
   ```

---

## Notes

- Ensure all dependencies are installed for the app to function correctly. Refer to platform-specific setup
  documentation if any dependencies are missing.
- The app supports multiple flavors for different environments (e.g., `dev`, `uat`, `prod`). Define these in `.env`
  files
  and pass them using the `--dart-define-from-file` flag.
- If you encounter build issues, verify SDKs, permissions, and configurations in the project setup.

---

## Additional Information

- **Build Flavors**: Flavors enable different app configurations for various environments or features. Consult the
  project documentation or development team for details on managing flavors.
- **Environment Variables**: Configuration settings for each flavor are stored in `.env` files. Ensure the correct
  settings are in place before building.
- **App Configuration**: Customize debug and release configurations using specific `.env` files as needed.