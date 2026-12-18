import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:recipe_explorer/screens/about_screen.dart';

void main() {
  testWidgets('About screen shows title and student info', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: AboutScreen()));

    expect(find.text('About'), findsOneWidget);
    expect(find.text('CHISHTIA NION UTSHO'), findsOneWidget);
    expect(find.text('Student ID: 2024691128'), findsOneWidget);
  });
}
