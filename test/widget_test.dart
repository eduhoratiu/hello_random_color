// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_random_color/main.dart';

/// Smoke tests for the Hello Random Color app.
void main() {
  /// Matches a hexadecimal color code such as #1A2B3C.
  final Finder hexCodeText = find.byWidgetPredicate(
    (Widget widget) => widget is Text && RegExp(r'^#[0-9A-F]{6}$').hasMatch(widget.data ?? ''),
  );

  testWidgets('Home screen shows the title and a color code', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloRandomColorApp());

    expect(find.text('Hello Random Color'), findsOneWidget);
    expect(hexCodeText, findsOneWidget);
  });

  testWidgets('Shuffle button keeps showing a color code', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloRandomColorApp());

    await tester.tap(find.byIcon(Icons.shuffle_rounded));
    await tester.pumpAndSettle();

    expect(hexCodeText, findsOneWidget);
  });
}
