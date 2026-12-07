import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:telegram_clone/main.dart';
import 'package:telegram_clone/profile.dart';

// By default, tests draw text with a placeholder font whose letters are wider
// than Roboto, so text that fits on a phone would overflow here. Load the
// Roboto font that comes with the Flutter SDK instead.
Future<void> loadRoboto() async {
  String fonts =
      '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  FontLoader loader = FontLoader('Roboto');
  for (String file in [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
  ]) {
    loader.addFont(
      File(
        '$fonts/$file',
      ).readAsBytes().then((bytes) => ByteData.sublistView(bytes)),
    );
  }
  await loader.load();
}

void main() {
  setUpAll(loadRoboto);

  // Test at the size of the Figma frame: 412 x 917 logical pixels.
  // A layout problem, such as a Row that overflows, fails the test.
  void useFigmaSize(WidgetTester tester) {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(412, 917);
    addTearDown(tester.view.reset);
  }

  testWidgets('Chat list shows every chat', (WidgetTester tester) async {
    useFigmaSize(tester);
    await tester.pumpWidget(const MyApp());

    expect(find.text('Telegram'), findsOneWidget);
    for (Chat chat in chats) {
      expect(find.text(chat.displayName), findsOneWidget);
    }
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('Profile shows the user details', (WidgetTester tester) async {
    useFigmaSize(tester);
    await tester.pumpWidget(const MaterialApp(home: Profile()));

    expect(find.text('Diniosaur'), findsOneWidget);
    expect(find.text('+888 888 888'), findsOneWidget);
    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Birthday'), findsOneWidget);
  });
}
