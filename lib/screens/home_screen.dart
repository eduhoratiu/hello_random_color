// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

// Serviciile platformei; de aici folosim clipboard-ul, pentru copierea codului culorii.
import 'package:flutter/services.dart';

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

import '../common/strings.dart' as strings;
import '../common/urls.dart' as urls;
import '../utils/color_utils.dart' as color_utils;
import '../utils/utils.dart' as utils;
import '../widgets/color_display.dart';
import 'color_preview_screen.dart';

/// Ecranul principal: afișează o culoare aleatorie și codul ei.
///
/// Butonul plutitor alege o culoare nouă. Din bara de sus, culoarea se poate previzualiza pe tot
/// ecranul, iar codul ei se poate copia.
class const HomeScreen({super.key}) extends StatefulWidget {
  /// Creează ecranul principal.
  this;

  // Un StatefulWidget își ține datele care se schimbă într-un obiect separat, de tip State.
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// Starea ecranului principal: culoarea afișată acum.
class _HomeScreenState extends State<HomeScreen> {
  /// Culoarea afișată acum; late înseamnă că primește valoarea mai târziu, în initState.
  late Color _randomColor;

  /// Alege prima culoare, o singură dată, când se creează starea.
  @override
  void initState() {
    // Lasă întâi clasa State să-și facă pregătirile, ca super.metoda() din Java.
    super.initState();

    _shuffleColor(changeState: false);
  }

  /// Alege o culoare nouă și, dacă changeState este true, reconstruiește ecranul.
  void _shuffleColor({bool changeState = true}) {
    _randomColor = color_utils.randomColor();

    // setState anunță Flutter că starea s-a schimbat, ca să apeleze din nou build. În initState nu
    // e nevoie, fiindcă ecranul nici nu a fost desenat încă.
    if (changeState) setState(() {});
  }

  /// Execută acțiunea aleasă din bara de sus.
  void _onAppBarAction(_AppBarActions action) {
    switch (action) {
      case _AppBarActions.colorPreview:
        // Navigator.push deschide un ecran nou peste cel curent; butonul Back îl închide.
        Navigator.push(
          context,

          // MaterialPageRoute construiește ecranul nou și animația de trecere spre el.
          MaterialPageRoute(
            builder: (context) => ColorPreviewScreen(color: _randomColor),
          ),
        );
        break;

      case _AppBarActions.copy:
        // O funcție async scrisă și apelată pe loc, ca să putem aștepta (await) clipboard-ul.
        (() async {
          // ScaffoldMessenger se ia înainte de await: după await, context poate să nu mai fie
          // valid, de exemplu dacă ecranul s-a închis între timp.
          final messengerState = ScaffoldMessenger.of(context);
          final colorCode = color_utils.toHexString(_randomColor);

          // try/catch prinde o eroare a clipboard-ului, ca în Java și JavaScript.
          try {
            await Clipboard.setData(ClipboardData(text: colorCode));
            utils.showSnackBar(messengerState, strings.copiedSnack(colorCode));
          } catch (error) {
            utils.showSnackBar(messengerState, strings.copiedErrorSnack(colorCode));
          }
        }());
        break;

      case _AppBarActions.about:
        // Deschide pagina aplicației în browser.
        utils.launchUrlExternal(context, urls.aboutUrl);
        break;
    }
  }

  // build descrie ce afișează ecranul; Flutter o apelează din nou după fiecare setState.
  @override
  Widget build(BuildContext context) {
    // Scaffold este scheletul unui ecran Material: bară sus, conținut, buton plutitor.
    return Scaffold(
      // Bara de sus, cu titlul și acțiunile; onAction primește acțiunea aleasă.
      appBar: _AppBar(
        onAction: _onAppBarAction,
      ),

      // Conținutul ecranului: culoarea aleatorie, cu codul ei în mijloc.
      body: ColorDisplay(
        color: _randomColor,
      ),

      // Butonul rotund din colțul din dreapta jos; .large este varianta mai mare.
      floatingActionButton: FloatingActionButton.large(
        // Textul care apare când ții mouse-ul deasupra butonului sau apeși lung pe el.
        tooltip: strings.homeFabTooltip,

        // La apăsare, alege o culoare nouă.
        onPressed: () => _shuffleColor(),

        // Iconița din buton.
        child: const Icon(Icons.shuffle_rounded),
      ),
    );
  }
}

/// Acțiunile din bara de sus a ecranului principal.
enum _AppBarActions { colorPreview, copy, about }

/// Bara de sus a ecranului principal, cu titlul, butonul de previzualizare și meniul.
class const _AppBar({
  // `final` face din parametru și un câmp al clasei, iar `required` îl face obligatoriu.
  /// Funcția apelată cu acțiunea aleasă de utilizator.
  required final Function(_AppBarActions action) onAction,
}) extends StatelessWidget implements PreferredSizeWidget {
  /// Creează bara de sus.
  this;

  // build descrie bara de sus.
  @override
  Widget build(BuildContext context) {
    // AppBar este bara de sus a ecranului.
    return AppBar(
      // Titlul din bară.
      title: const Text(strings.homeScreenTitle),

      // actions: butoanele din dreapta barei, în ordinea în care apar.
      actions: <Widget>[
        // Butonul care deschide ecranul de previzualizare.
        IconButton(
          // Iconița butonului, un ochi.
          icon: const Icon(Icons.visibility_rounded),

          // Textul care apare când ții mouse-ul deasupra butonului sau apeși lung pe el.
          tooltip: strings.colorPreviewActionTooltip,

          // La apăsare, trimite acțiunea mai departe, către ecranul principal.
          onPressed: () => onAction(_AppBarActions.colorPreview),
        ),

        // Butonul cu trei puncte, care deschide un meniu; <_AppBarActions> e tipul valorilor lui.
        PopupMenuButton<_AppBarActions>(
          // Se apelează cu valoarea opțiunii alese.
          onSelected: onAction,

          // Construiește opțiunile meniului, de fiecare dată când se deschide.
          itemBuilder: (BuildContext context) => <PopupMenuEntry<_AppBarActions>>[
            // Opțiunea care copiază codul culorii.
            const PopupMenuItem<_AppBarActions>(
              // Valoarea primită de onSelected când alegi opțiunea.
              value: _AppBarActions.copy,

              // Textul opțiunii.
              child: Text(strings.copyAction),
            ),

            // Opțiunea care deschide pagina aplicației.
            const PopupMenuItem<_AppBarActions>(
              value: _AppBarActions.about,
              child: Text(strings.aboutAction),
            ),
          ],
        ),
      ],
    );
  }

  // Scaffold cere ca appBar să-și spună înălțimea dinainte, prin PreferredSizeWidget. AppBar o
  // știe singur, dar _AppBar, care doar îl învelește, trebuie s-o declare. kToolbarHeight este
  // înălțimea standard a unei bare de sus.
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
