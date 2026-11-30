// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

/// Funcții ajutătoare pentru lucrul cu culori.
library;

// Biblioteca de matematică din Dart; de aici folosim Random, generatorul de numere aleatorii.
import 'dart:math';

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

/// Generatorul de numere aleatorii, creat o singură dată și folosit pentru fiecare culoare.
Random _random = Random();

/// Creează o culoare aleatorie, complet opacă.
Color randomColor() {
  // Alfa (opacitatea) 255, apoi roșu, verde și albastru, fiecare un număr între 0 și 255.
  return Color.fromARGB(
    255,
    _random.nextInt(256),
    _random.nextInt(256),
    _random.nextInt(256),
  );
}

/// Returnează negru sau alb, oricare se vede mai bine pe culoarea dată.
Color contrastColor(Color color) {
  // Flutter estimează dacă o culoare e deschisă sau închisă; un switch acoperă ambele cazuri.
  switch (ThemeData.estimateBrightnessForColor(color)) {
    case Brightness.light:
      return Colors.black;
    case Brightness.dark:
      return Colors.white;
  }
}

/// Returnează codul hexazecimal al culorii, de exemplu #1A2B3C, sau fără # dacă withHash este
/// false.
String toHexString(Color color, {bool withHash = true}) {
  // toARGB32 dă culoarea ca un număr, AARRGGBB în hexazecimal; & 0xFFFFFF păstrează doar RRGGBB.
  // toRadixString(16) îl scrie în baza 16, iar padLeft adaugă zerouri în față până la 6 cifre.
  final hex = (color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase();
  return withHash ? '#$hex' : hex;
}
