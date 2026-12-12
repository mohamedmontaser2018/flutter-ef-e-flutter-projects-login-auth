# Flutter Login & Sign-up with SQLite

An offline-first authentication flow in **Flutter** backed by a local **SQLite** database (`sqflite`). Users can sign up, log in, and view a profile with a picture chosen from the gallery.

![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?logo=dart&logoColor=white) ![SQLite](https://img.shields.io/badge/SQLite-003B57?logo=sqlite&logoColor=white)

## Features
- Sign-up and login screens with form validation and password visibility toggle
- Users stored in a local SQLite table through a `DatabaseHelper` (create table, insert, authenticate, fetch user)
- Profile screen with avatar from `image_picker`
- Reusable UI components: custom button, input field and colour palette

## Structure
```
lib/
  main.dart
  SQLite/database_helper.dart   database open/create + queries
  JSON/users.dart               Users model (toMap / fromMap)
  Views/                        auth, login, signup, profile screens
  Components/                   button, text field, colors
```

## Run
```bash
flutter pub get
flutter run
```
