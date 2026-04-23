# Mounet App

A marketplace/delivery mobile application built with Flutter.

## Setup Instructions

1. **Install Flutter**: Make sure you have Flutter installed. Visit [flutter.dev](https://flutter.dev/docs/get-started/install)

2. **Navigate to the project directory**:
   ```bash
   cd mounet_app
   ```

3. **Get dependencies**:
   ```bash
   flutter pub get
   ```

4. **Run the app**:
   ```bash
   flutter run
   ```

## Current Features

### ✅ Completed Screens
- **Splash Screen**: Auto-navigates to login after 3 seconds
- **Login Screen**: Username and password inputs with navigation to signup
- **Signup Screen**: Full registration form with name, username, phone number, email, and password

### Navigation Flow
```
Splash Screen (3s) → Login Screen ⟷ Signup Screen
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
└── screens/
    ├── splash_screen.dart    # Initial splash screen
    ├── login_screen.dart     # Login page
    └── signup_screen.dart    # Registration page
```

## Design Notes

- Uses custom green mountain background representing Lebanon
- Black bordered inputs and buttons
- Minimalist serif typography
- Green (#7AB87D) accent color
