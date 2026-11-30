// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

import '../utils/color_utils.dart' as color_utils;

/// Umple tot spațiul cu o culoare și afișează codul ei în mijloc, cu trecere animată la o culoare
/// nouă.
class const ColorDisplay({
  super.key,

  /// Culoarea afișată.
  required final Color color,
}) extends StatelessWidget {
  /// Creează widget-ul care afișează culoarea.
  this;

  // Metoda build descrie ce afișează widget-ul.
  @override
  Widget build(BuildContext context) {
    // Negru sau alb, oricare se vede mai bine pe culoarea afișată.
    final contrastColor = color_utils.contrastColor(color);

    // AnimatedContainer trece treptat de la vechile valori la cele noi, aici de la o culoare la
    // alta, fără cod de animație scris de noi.
    return AnimatedContainer(
      // Cât durează trecerea la o culoare nouă.
      duration: const Duration(seconds: 1),

      // Culoarea de fundal.
      color: color,

      // double.infinity: cât de lat și de înalt se poate, adică tot spațiul primit.
      width: double.infinity,
      height: double.infinity,

      // Textul stă în mijloc.
      alignment: Alignment.center,

      // 16 pixeli logici liberi pe margini, ca textul să nu atingă marginea ecranului.
      padding: const EdgeInsets.all(16.0),

      // Codul culorii, de exemplu #1A2B3C.
      child: Text(
        color_utils.toHexString(color),

        // Stilul headlineLarge din temă, un text mare, colorat cu culoarea de contrast.
        // `!` îi spune lui Dart că stilul sigur există (nu e null).
        style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: contrastColor),
      ),
    );
  }
}
