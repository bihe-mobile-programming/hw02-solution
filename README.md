# Homework 02 - Telegram screens

This is the solution for Homework 02. It builds two screens from the Telegram
Figma design: the chat list and the profile.

The two screens are not connected yet. You will connect them in a later
assignment. For now, each screen has its own `main` method.

## Run the app

Run the chat list:

```bash
flutter run
```

Run the profile screen:

```bash
flutter run -t lib/profile.dart
```

## Two ways to build the same design

Both screens have a `useFlutterWidgets` switch:

- `true` (the default) uses Flutter's ready-made widgets, such as `AppBar`,
  `IconButton`, `TextButton` and `FloatingActionButton`. These widgets
  respond to taps.
- `false` builds the same design with plain `Container`, `Row`, `Column` and
  `Stack` widgets. Nothing responds to taps.

Change the default value in `HomePage` (`lib/main.dart`) or `Profile`
(`lib/profile.dart`) to compare the two.

## Run the tests

```bash
flutter test
```

The tests build each screen at the Figma size (412 x 917) and check that the
main text is on the screen.
