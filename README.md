# login_ui

A Flutter login/signup UI with local SQLite persistence and a modern gradient design.

## Overview

This project implements a simple user authentication flow using:
- `sqflite` for local SQLite storage
- `shared_preferences` for lightweight persistent storage patterns
- `http` for a sample external auth service (currently present but not wired into the UI)
- A welcome screen, sign-in screen, and sign-up screen

## App Flow

1. `lib/main.dart` launches the app and opens `home.dart`.
2. `home.dart` shows a welcome screen with:
   - `SIGN IN` button to navigate to the login screen
   - `SIGN UP` button to navigate to the registration screen
3. `signin.dart` validates email/password and checks credentials against the local SQLite user table.
4. `singup.dart` validates the signup form and stores new user records in local SQLite.

## Screens

- `home.dart`: Welcome screen with navigation to sign in and sign up.
- `signin.dart`: Login screen with form validation and local database authentication.
- `singup.dart`: Registration screen with form validation and password confirmation.
- `auth_service.dart`: External login helper for `https://reqres.in/api/login` (currently unused by the UI).

## Local Database

The local database helper is in `lib/database/local/localdp.dart` and provides:
- `user_detail(...)`: inserts new user records into the `user` table
- `checklogin(...)`: validates login credentials against stored user records
- `getlogin()`: retrieves all saved users

The table schema includes:
- `ID` (primary key)
- `FULLName`
- `Email` (unique)
- `Password`

## Dependencies

The app uses the following dependencies:
- `flutter`
- `http`
- `shared_preferences`
- `sqflite`
- `path_provider`
- `path`
- `cupertino_icons`

## Getting Started

1. Ensure Flutter is installed and configured.
2. From the project root, run:
   ```bash
   flutter pub get
   flutter run
   ```
3. Use the welcome screen to navigate to sign up or sign in.

## Notes

- The signup screen currently uses local SQLite for user registration.
- The sign-in screen validates against the same local SQLite records.
- `auth_service.dart` contains sample external authentication logic but is not used in the app flow yet.
- Password fields use basic validation; consider adding stronger security and encryption before production.

## Improvements

Potential next steps:
- Add persistent login state using `SharedPreferences` or secure storage.
- Use the existing `AuthService` to connect login/signup flows to a real backend.
- Improve error handling for duplicate email registration and failed database operations.
- Add logout and profile screens.
