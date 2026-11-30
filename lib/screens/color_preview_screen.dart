// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

import '../utils/color_utils.dart' as color_utils;

/// Ecranul de previzualizare: culoarea pe tot ecranul, cu doar butonul Back în bara de sus.
class const ColorPreviewScreen({
  super.key,

  /// Culoarea afișată pe tot ecranul.
  required final Color color,
}) extends StatelessWidget {
  /// Creează ecranul de previzualizare.
  this;

  // Metoda build descrie ce afișează ecranul.
  @override
  Widget build(BuildContext context) {
    // Negru sau alb, oricare se vede mai bine pe culoarea afișată.
    final contrastColor = color_utils.contrastColor(color);

    // Un Scaffold fără body: culoarea de fundal umple tot ecranul.
    return Scaffold(
      // Culoarea fundalului.
      backgroundColor: color,

      // Bara de sus; Flutter adaugă singur butonul Back, fiindcă ecranul a fost deschis cu push.
      appBar: AppBar(
        // Aceeași culoare ca fundalul, ca bara să nu se vadă.
        backgroundColor: color,

        // Culoarea butonului Back, ca să se vadă pe culoarea barei.
        foregroundColor: contrastColor,

        // Fără umbră sub bară; în Material 3 e deja 0, aici o scriem explicit.
        elevation: 0.0,
      ),
    );
  }
}
