# Space Trade Test App

A Flutter application demonstrating authentication flows with clean architecture principles, state management using BLoC pattern, and dependency injection.

## 🏗️ Project Structure

The project follows a feature-based architecture with clear separation of concerns:

```
lib/
├── core/                           # Core functionality and utilities
│   ├── app_storage/               # Local storage management
│   ├── constants/                 # App-wide constants
│   ├── injection/                 # Dependency injection setup
│   ├── network/                   # Network layer and API handling
│   ├── providers/                 # Global state providers
│   ├── theme/                     # App theming and design system
│   ├── utils/                     # Utility functions and extensions
│   └── widgets/                   # Reusable UI components
├── features/                      # Feature modules
│   ├── app/                      # App-level configuration
│   └── auth/                     # Authentication feature
│       ├── data/                 # Data layer (models, repositories)
│       ├── domain/               # Business logic and entities
│       └── presentation/         # UI layer (screens, cubits)
└── gen/                          # Generated files (assets, fonts)
```

### Key Architectural Patterns

- **Clean Architecture**: Separation of data, domain, and presentation layers
- **Repository Pattern**: Abstraction layer for data operations
- **Dependency Injection**: Using `get_it` and `injectable` for service locator pattern
- **Feature-based Organization**: Each feature is self-contained with its own layers

## 🎯 State Management Logic

The app uses **BLoC (Business Logic Component)** pattern for state management:

### Authentication Flow States

1. **Login Flow**:
   - `LoginInitiateLoading` → `LoginInitiateSuccess/Error`
   - `LoginCompleteLoading` → `LoginCompleteSuccess/Error`

2. **Signup Flow**:
   - `InitiateLoading` → `InitiateSuccess/Error`
   - `CompleteLoading` → `CompleteSuccess/Error`

3. **Forgot Password Flow**:
   - `ForgotPasswordLoading` → `ForgotPasswordSuccess/Error`
   - `ResetPasswordLoading` → `ResetPasswordSuccess/Error`

### State Management Benefits

- **Predictable State Changes**: Each action has a corresponding state
- **Separation of Concerns**: Business logic is separated from UI
- **Testability**: States can be easily tested in isolation
- **Reactive UI**: UI automatically updates based on state changes

## ⚠️ Known Issues

### OTP Verification Problem

**Issue**: The app currently cannot complete authentication flows due to persistent "Incorrect OTP" errors.

**Root Cause**: The OTP verification is failing at the API level, preventing users from completing:
- Account creation
- Login verification
- Password reset

**Impact**: Users cannot proceed beyond the OTP verification step, making the app non-functional for authentication purposes.

**Workaround**: This appears to be a backend/API issue rather than a frontend implementation problem. The OTP validation logic is correctly implemented in the UI.

## 🚀 How to Run the App

### Prerequisites

- Flutter SDK (version 3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or physical device
- iOS Simulator or device (for iOS development)

### Setup Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd space_trade_test
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate necessary files**
   ```bash
   # Generate dependency injection files
   flutter packages pub run build_runner build
   
   # Generate asset files
   flutter packages pub run flutter_gen:generate
   ```

4. **Run the app**
   ```bash
   # For debug mode
   flutter run
   
   # For release mode
   flutter run --release
   ```

### Platform-Specific Setup

#### Android
- Ensure Android SDK is properly configured
- Have an Android emulator running or device connected
- Run `flutter run` in the project directory

#### iOS
- Ensure Xcode is installed and configured
- Have iOS Simulator running or device connected
- Run `flutter run` in the project directory

## 📱 App Features

- **Authentication**: Login, Signup, Forgot Password flows
- **OTP Verification**: 6-digit OTP input with custom numpad
- **Password Creation**: Secure password creation with validation rules
- **Responsive Design**: Mobile-first design with Material Design 3
- **Theme Support**: Light and dark theme support
- **Form Validation**: Comprehensive input validation and error handling

## 🛠️ Dependencies

### Core Dependencies
- `flutter_bloc`: State management
- `get_it`: Dependency injection
- `injectable`: Code generation for DI
- `dio`: HTTP client for API calls
- `shared_preferences`: Local storage
- `freezed`: Immutable data classes

### UI Dependencies
- `flutter_svg`: SVG support
- `pinput`: OTP input widget
- `fluttertoast`: Toast notifications

## 🔧 Development

### Code Generation Commands

```bash
# Generate all files
flutter packages pub run build_runner build --delete-conflicting-outputs

# Watch for changes
flutter packages pub run build_runner watch
```

### Project Configuration

- **Base URL**: `https://xyz.getspacetrade.com`
- **API Endpoints**: Defined in `lib/core/network/endpoints.dart`
- **Theme**: Custom design system with Space Trade branding
- **Fonts**: Clash Display font family

## 📝 Notes

- The app is currently in development/testing phase
- OTP functionality needs backend fixes to work properly
- All UI components and state management are fully implemented
- The app follows Flutter best practices and modern architecture patterns

## 📄 License

This project is for testing purposes only.
