# Flutter Todo App

A simple Flutter todo app with local persistence using Hive CE.

This project was built as a beginner-friendly practice app to learn how a Flutter app is structured, how state updates the UI, and how local data can stay saved after the app is closed.

## Features

- Add a new todo
- Mark a todo as completed or incomplete
- Edit an existing todo
- Delete a todo
- Persist todos locally on the device
- Automatically refresh the list when stored data changes

## Tech Stack

- Flutter
- Dart
- Hive CE
- Hive CE Flutter

## Project Structure

```text
lib/
  app.dart
  main.dart
  hive_registrar.g.dart
  models/
    todo.dart
    todo.g.dart
  screens/
    home_screen.dart
  services/
    todo_storage.dart
  widgets/
    todo_input.dart
    todo_item.dart
```

## How It Works

- `main.dart` initializes Hive and opens the local `todos` box.
- `app.dart` sets up the app shell with `MaterialApp`.
- `home_screen.dart` shows the main todo UI and connects user actions to storage.
- `todo_storage.dart` handles reading, adding, updating, and deleting todos.
- `todo.dart` defines the todo model stored in Hive.
- `todo_input.dart` contains the input field and add button.
- `todo_item.dart` displays each todo row with complete, edit, and delete actions.

## Getting Started

### Prerequisites

- Flutter SDK installed
- A device emulator or physical device

### Run the app

```bash
flutter pub get
flutter run
```

## Local Persistence

This app uses Hive CE for local storage. Todos are saved on the device, so they remain available after restarting the app.

## What I Learned Building This

- Flutter project structure
- Stateless and Stateful widgets
- Layout with `Column`, `Row`, `Expanded`, and `ListView`
- User input with `TextField` and `TextEditingController`
- Reactive UI updates with `ValueListenableBuilder`
- Local persistence with Hive CE

## Future Improvements

- Add filters for all, completed, and pending todos
- Add due dates
- Add search
- Improve date formatting
- Add light/dark theme toggle

## Author

Built by the project owner as a Flutter learning project.
