# Perfect Wedding Planner

Perfect Wedding Planner is a comprehensive mobile application designed to streamline the wedding planning process. It
offers a suite of features that assist users in managing every aspect of their wedding, from budgeting and vendor
coordination to guest list management and event scheduling.

## Getting Started

This guide will help you set up and run the Perfect Wedding Planner app for both development and production
environments. It includes instructions for building the app for Android and iOS platforms, accommodating different build
flavors such as debug and release.

### Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter SDK**: [Flutter Installation Guide](https://flutter.dev/docs/get-started/install)
- **Dart SDK**: Comes bundled with Flutter
- **Android Studio**: [Android Studio Installation](https://developer.android.com/studio)
- **Xcode (for iOS)**: [Xcode Installation](https://developer.apple.com/xcode/)

### 1. Run the App in Debug or Release Mode with Flavor

1. Run the following command to auto-generate code with `build_runner` before running the application in debug or
   release mode:
   ```shell
   dart run build_runner watch --delete-conflicting-outputs
   ```
2. To run the Android app in debug mode with a specific flavor, use the following command:
   ```shell
   flutter run --debug --flavor <flavor> --dart-define-from-file=.env/<flavor>.json
   ```
3. To run the Android app in release mode with a specific flavor, use the following command:
   ```shell
   flutter run --release --flavor <flavor> --dart-define-from-file=.env/<flavor>.json
   ```

### 2. Build iOS IPA or Android APK/App Bundle in Debug or Release Mode with Flavor

1. Navigate to the project directory in your terminal.
2. Run the following command to give execution permissions to the `build.sh` file:
    ```shell
   chmod +x build.sh
   ```
3. Execute the script by running:
    ```shell
   ./build.sh
   ```
   **Note:** Follow the prompts in the script to complete the build process.

### Alternative Commands

1. Build Android Universal APK
    ```shell
    flutter build apk --flavor <flavour> --dart-define-from-file=.env/<flavour>.json --release
    ```

2. Build Android APK Using Split per ABI:
    ```shell
    flutter build apk --split-per-abi --flavor <flavour> --dart-define-from-file=.env/<flavour>.json --release
    ```

3. Build Android AAB (Android App Bundle):
    ```shell
    flutter build appbundle --flavor <flavour> --dart-define-from-file=.env/<flavour>.json --release
    ```

4. Build iOS IPA:
    ```shell
    flutter build ipa --flavor <flavour> --dart-define-from-file=.env/<flavour>.json --release
    ```

5. Build macOS Executable:
   ```shell
   flutter build macos
   ```

### Notes

* Ensure that all necessary dependencies are installed for the app to function correctly. If any dependencies are
  missing, refer to the platform-specific setup documentation.

* The app supports different flavors for different environments (e.g., development, production). These can be defined in
  the .env files and passed using the --dart-define-from-file flag.

* If you encounter issues with building the app, please check for any missing SDKs, permissions, or configurations in
  the project setup.

### Additional Information

* Build Flavors: Flavors allow you to create different configurations of the app (e.g., for different environments or
  features). Refer to the project documentation or consult with the development team for details on how to define and
  manage flavors.

* Environment Variables: The .env file stores configuration settings for each flavor. Make sure that the correct
  environment settings are in place before building.

* App Configuration: Configuration for different environments (debug, release) can be handled using specific .env files.
  Customize these according to your needs.