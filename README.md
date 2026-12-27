# Sneakers App - Flutter

A modern and stylish Sneakers App built with Flutter, featuring a beautiful UI design and smooth animations. The design and the app code are by AmirBayat0. I changed the profile name, adjusted the dependencies and added more platform folders as Flutter practice (see [Credits](#-credits)). The shoes and the bag use sample data in the code, and there is no real shop, account or payment.

## 

![232321151-37b8be99-71fe-4eb8-9125-d96a36aa283f](https://github.com/user-attachments/assets/e7639623-6caa-4918-9ed0-9a0e5211b365)


## ✨ Features

- Beautiful and responsive UI design
- Custom animations and transitions
- Material Design implementation
- Home, detail, bag and profile screens with sample data
- Project folders for iOS, macOS, Web, Windows and Linux
- Custom navigation bar
- Font Awesome integration

## 🔧 Prerequisites

Before you begin, ensure you have met the following requirements:

* Flutter SDK (checked with Flutter 3.29.0)
* Dart SDK (included with Flutter; `pubspec.yaml` declares `>=2.15.1 <3.0.0`)
* Android Studio / XCode (for mobile deployment)
* Git

## 🚀 Getting Started

To get a local copy up and running, follow these simple steps:

1. Clone the repository
   ```sh
   git clone https://github.com/faresfadly1/SNEAKERS_APP.git
   ```

2. Navigate to project directory
   ```sh
   cd SNEAKERS_APP
   ```

3. Install dependencies
   ```sh
   flutter pub get
   ```

4. Run the app
   ```sh
   flutter run
   ```

## 📦 Dependencies

This project uses the following dependencies:

- cupertino_icons: ^1.0.2
- font_awesome_flutter: ^9.2.0
- custom_navigation_bar: ^0.8.2
- simple_animations: 4.0.1
- supercharged: ^2.1.1
- flutter_launcher_icons: ^0.14.3

## 🎯 Project Structure

```
lib/
├── animation/     # Custom animations
├── data/         # Data models and services
├── models/       # Business logic models
├── theme/        # App theming
├── utils/        # Utility functions
├── view/         # UI screens
├── widget/       # Reusable widgets
└── main.dart     # Entry point
```

## 🖼️ Assets

The project includes:
- Custom fonts (OpenSans and Quicksand)
- Images in assets/images/

## 💫 Running on Different Platforms

### Web
```sh
flutter run -d chrome
```

### iOS

Start a simulator or connect an iPhone, then:

```sh
flutter run
```

### Android

There is no ready `android/` folder in this repository. The old one is kept in `android_backup/`. Create a new one first, then run the app on a connected device or emulator:

```sh
flutter create --platforms=android .
flutter run
```

### macOS
```sh
flutter run -d macos
```

## 🧪 Testing

```sh
flutter analyze
flutter test
```

Checked in December 2026 with Flutter 3.29.0:

- `flutter pub get` installs the locked versions without errors
- `flutter analyze` reports 2 style and deprecation hints, no errors
- `flutter test` passes 8 tests: the start screen, the navigation bar, the empty bag, opening a shoe and going back, choosing a size, adding a shoe only once, removing a shoe, and the total price

## ⚠️ Known Limitations

- Sample data only: no backend, sign-in, wishlist storage, checkout or payment
- 33 packages have newer versions than the ones locked in `pubspec.lock`
- The app was not run again on every platform listed above
- The shoe pictures show Nike products. Nike names and images belong to Nike; this project is not connected to Nike

## 🤝 Contributing

Contributions are welcome! Feel free to submit a Pull Request.

## 📝 License

Apache License 2.0, the license of the original project. See [LICENSE](LICENSE). The fonts and the Nike pictures are not covered by it; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## 🙏 Credits

This app is based on [Sneakers-shop-app-Flutter](https://github.com/AmirBayat0/Sneakers-shop-app-Flutter) by AmirBayat0 (Programming with Flexz), published under the Apache License 2.0. The design, the Dart code and the preview image are theirs. When compared in December 2026, 25 of the 26 Dart files were the same as in that project; the only change was the name on the profile screen.

My own part is small: the profile name, the `pubspec.yaml` changes, the added platform folders, the cleanup of generated files and this README. The full list is in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

## 👤 Contact

If you have any questions, feel free to reach out.

Inst: cdatacamp (https://www.instagram.com/cdatacamp?igsh=MXMyM2J5cmdpeHJ1NQ%3D%3D&utm_source=qr)

## ⭐️ Show your support

Give a ⭐️ if you like this project!
