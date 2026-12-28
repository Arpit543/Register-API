# Notes Hub (`bloc_api`)

A Flutter application built with the BLoC pattern for user authentication and academic notes sharing.

## Features

- **Authentication**: Splash screen, Login, Registration (with cascading Country/State/City and Stream/Subject selectors), Email OTP verification, and Forgot Password reset.
- **Notes Dashboard**: Pull-to-refresh feed displaying notes with subject/stream tags, descriptions, attachment badges, author info, and dates.
- **Upload Notes**: Create notes with subject selection, title, description, and image, audio, or PDF file attachments.

## Tech Stack

- **Framework**: Flutter (Material 3)
- **State Management**: `flutter_bloc`, `equatable`, `provider`
- **Networking & Storage**: `http`, `shared_preferences`
- **Media & Navigation**: `get`, `image_picker`, `file_picker`

## Project Structure

```text
lib/
├── core/
│   ├── bloc/          # Auth, address, stream, subject, and notes BLoCs
│   ├── Model/         # API request/response models
│   ├── repository/    # AuthRepo API integration layer
│   └── service/       # HTTP service, URLs, validation, and preferences
├── ui/
│   ├── theme/         # Centralized Material 3 theme (AppTheme)
│   ├── view/          # Authentication and Notes screens
│   └── widget/        # Reusable buttons, text fields, and snackbars
└── main.dart
```

## Getting Started

1. Install dependencies:
   ```bash
   flutter pub get
   ```
2. Run on a connected device or emulator:
   ```bash
   flutter run
   ```
