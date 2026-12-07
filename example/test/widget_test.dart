import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_flashlight_plugin_example/main.dart';

void main() {
  testWidgets('renders flashlight toggle button', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: FlashlightExampleApp()));

    expect(find.text('Ліхтарик вимкнено'), findsOneWidget);
    expect(find.text('Перемкнути ліхтарик'), findsOneWidget);
  });
}
