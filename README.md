# LP Zip App

A Flutter application for managing and comparing LPG (Liquefied Petroleum Gas) prices by apartment complex.

## Features

- **Interactive Map**: Naver Maps integration with zoom-based clustering
- **LPG Price Tracking**: Monitor and compare LPG prices across different areas
- **User Authentication**: Firebase-based login and signup system
- **Bill Management**: Upload and track LPG bills
- **Multi-language Support**: Korean and English localization
- **Real-time Data**: Firestore integration for live price updates

## Getting Started

This project is a starting point for a Flutter application.

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / Xcode for mobile development
- Firebase project setup

### Installation

1. Clone the repository
```bash
git clone https://github.com/yunseongkim2029/LP_ZIP_APP.git
cd LP_ZIP_APP
```

2. Install dependencies
```bash
flutter pub get
```

3. Configure Firebase
   - Add `google-services.json` to `android/app/`
   - Add `GoogleService-Info.plist` to `ios/Runner/`

4. Run the app
```bash
flutter run
```

## Project Structure

```
lib/
├── core/localization/     # Language support
├── data/                  # Data layer
├── domain/models/         # Business models
├── presentation/          # UI screens and widgets
│   ├── screens/          # Screen implementations
│   ├── themes/           # App theming
│   └── widgets/          # Reusable components
└── services/             # Firebase and other services
```

## Technologies Used

- **Flutter**: Cross-platform mobile development
- **Firebase**: Authentication, Firestore database
- **Naver Maps**: Map integration and clustering
- **Provider**: State management
- **Shared Preferences**: Local storage

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
