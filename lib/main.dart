// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

// Pachetul Material: widget-uri de bază, culori și iconițe.
import 'package:material_ui/material_ui.dart';

// Textele aplicației; `as strings` le folosește cu prefix, de exemplu strings.appName.
import 'common/strings.dart' as strings;

// Ecranul principal, aflat în folderul screens/.
import 'screens/home_screen.dart';

/// Punctul de intrare al aplicației: pornește widget-ul HelloRandomColorApp.
void main() {
  runApp(const HelloRandomColorApp());
}

/// Rădăcina aplicației: configurează MaterialApp, cu temele și primul ecran.
class const HelloRandomColorApp({super.key}) extends StatelessWidget {
  /// Creează aplicația.
  this;

  // Metoda build descrie ce afișează widget-ul; Flutter o apelează când are nevoie să-l deseneze.
  @override
  Widget build(BuildContext context) {
    // MaterialApp pregătește aplicația: tema, direcția textului, navigarea între ecrane.
    return MaterialApp(
      // Ascunde eticheta roșie "DEBUG" din colțul ecranului.
      debugShowCheckedModeBanner: false,

      // Numele aplicației folosit de sistem, de exemplu titlul tab-ului în browser.
      title: strings.appName,

      // Tema luminoasă, folosită când telefonul sau browserul are modul luminos.
      theme: ThemeData(
        // Tema este luminoasă: text închis pe fundal deschis.
        brightness: Brightness.light,

        // primary colorează, prin primaryContainer, butonul plutitor; onPrimary, iconița lui.
        // Bara de sus folosește culoarea surface, care aici rămâne albă, cea implicită.
        colorScheme: const ColorScheme.light(
          primary: Colors.white,
          onPrimary: Colors.black,
        ),
      ),

      // Tema întunecată, folosită când telefonul sau browserul are modul întunecat activ.
      darkTheme: ThemeData(
        // Tema este întunecată: text deschis pe fundal închis.
        brightness: Brightness.dark,

        // Aceleași roluri ca mai sus, cu negru în loc de alb. Bara de sus rămâne gri foarte închis,
        // culoarea surface implicită a temei întunecate.
        colorScheme: const ColorScheme.dark(
          primary: Colors.black,
          onPrimary: Colors.white,
        ),
      ),

      // Ecranul afișat când pornește aplicația.
      home: const HomeScreen(),
    );
  }
}
