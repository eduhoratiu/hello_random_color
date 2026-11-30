// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

import '../utils/color_utils.dart' as color_utils;

/// The color preview screen.
///
/// This screen is filled with the specified color, and only displays the default back action in the
/// app bar.
class const ColorPreviewScreen({
  super.key,

  /// The color to preview.
  required final Color color,
}) extends StatelessWidget {
  /// Creates a new color preview screen.
  this;

  @override
  Widget build(BuildContext context) {
    final Color contrastColor = color_utils.contrastColor(color);

    return Scaffold(
      backgroundColor: color,
      appBar: AppBar(
        backgroundColor: color,
        foregroundColor: contrastColor,
        elevation: 0.0,
      ),
    );
  }
}
