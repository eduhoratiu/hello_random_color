// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

// Instrumentele pentru teste: testWidgets, find, expect.
import 'package:flutter_test/flutter_test.dart';

// Pachetul Material, pentru Icons.
import 'package:material_ui/material_ui.dart';

import 'package:hello_random_color/main.dart';

/// Teste simple care pornesc aplicația și verifică ce afișează; rulează cu `flutter test`.
void main() {
  // Găsește un Text care arată ca un cod de culoare, de exemplu #1A2B3C.
  final hexCodeText = find.byWidgetPredicate(
    (Widget widget) => widget is Text && RegExp(r'^#[0-9A-F]{6}$').hasMatch(widget.data ?? ''),
  );

  testWidgets('Home screen shows the title and a color code', (WidgetTester tester) async {
    // Construiește aplicația, fără un telefon sau un browser.
    await tester.pumpWidget(const HelloRandomColorApp());

    // findsOneWidget: pe ecran trebuie să existe exact un astfel de widget.
    expect(find.text('Hello Random Color'), findsOneWidget);
    expect(hexCodeText, findsOneWidget);
  });

  testWidgets('Shuffle button keeps showing a color code', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloRandomColorApp());

    // Apasă butonul plutitor și așteaptă să se termine animația culorii.
    await tester.tap(find.byIcon(Icons.shuffle_rounded));
    await tester.pumpAndSettle();

    expect(hexCodeText, findsOneWidget);
  });
}
