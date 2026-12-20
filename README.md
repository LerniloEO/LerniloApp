# LerniloApp

Lernilo is the next-generation app for learning Esperanto.

> [!TIP]
> This repository contains the mobile app. For the documentation, see
> the [Lernilo Docs Website](https://scaui.dev/lernilo/) and for course
> the [LerniloApp repo](https://github.com/LerniloEO/Lernilo).

## Build

1. Install Flutter: [Flutter Docs](https://docs.flutter.dev/install)
2. Clone repository: `git clone https://github.com/LerniloEO/LerniloApp.git`
3. Open the new folder: `cd LerniloApp`
4. You can install Lernilo directly to your connected Android device
   using [ADB](https://developer.android.com/tools/adb): `flutter run --release`. Or you can
   build the APK directly: `flutter build apk`.

## Development

This app uses Drift's build_runner to generate `lib/database.g.dart` and `flutter_rust_bridge` for
the [Disvortilo](https://github.com/LerniloEO/disvortilo) integration.

* Drift: run `dart run build_runner build`
* Rust bridge: install once with
  `cargo install flutter_rust_bridge_codegen --version 2.13.0 --locked` and then run
  `flutter_rust_bridge_codegen generate`.
