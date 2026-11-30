// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

/// Funcții ajutătoare folosite de ecranele aplicației.
library;

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

// Pachetul care deschide adrese web în aplicația potrivită, de obicei browserul.
import 'package:url_launcher/url_launcher.dart';

import '../common/strings.dart' as strings;

/// Afișează un SnackBar, mesajul scurt din partea de jos a ecranului, cu textul dat.
void showSnackBar(ScaffoldMessengerState messengerState, String text) {
  final snackBar = SnackBar(content: Text(text));

  // Cu .. (cascada) apelăm două metode pe același obiect: întâi ascundem mesajul vechi, apoi îl
  // afișăm pe cel nou.
  messengerState
    ..removeCurrentSnackBar()
    ..showSnackBar(snackBar);
}

/// Deschide adresa url în afara aplicației, de obicei în browser, sau afișează un mesaj de eroare
/// dacă nu reușește.
Future<void> launchUrlExternal(BuildContext context, String url) async {
  // Ca la copiere, ScaffoldMessenger se ia înainte de await, cât timp context este sigur valid.
  final messengerState = ScaffoldMessenger.of(context);

  // launchUrl întoarce false când nu poate deschide adresa; excepțiile rare nu le tratăm aici.
  if (!await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication)) {
    showSnackBar(messengerState, strings.openUrlErrorSnack(url));
  }
}
