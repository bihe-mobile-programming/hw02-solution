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

## Files

- `lib/main.dart` - the chat list screen.
- `lib/profile.dart` - the profile screen.
- `lib/colors.dart` - the colours from the Figma design. Both screens use
  them.
- `lib/sizes.dart` - the sizes of the Figma frame. Both screens use them.

The bottom navigation bar is in both screen files on purpose. It will move
to one place when the screens are connected.

## Run the tests

```bash
flutter test
```

The tests build each screen at the Figma size (412 x 917) and check that the
main text is on the screen.
