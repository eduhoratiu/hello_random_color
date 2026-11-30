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
  // Constructorul primar stă în antetul clasei, între paranteze, după numele ei. Aici, în corpul
  // clasei, `this;` îi ține doar comentariul.
  /// Creează aplicația.
  this;

  // build descrie ce afișează widget-ul; Flutter o apelează când are nevoie să-l deseneze.
  @override
  Widget build(BuildContext context) {
    // MaterialApp pregătește aplicația: tema, direcția textului, navigarea între ecrane.
    return MaterialApp(
      // Ascunde eticheta roșie "DEBUG" din colțul ecranului.
      debugShowCheckedModeBanner: false,

      // Numele aplicației, afișat de sistem, de exemplu în lista aplicațiilor deschise.
      title: strings.appName,

      // Tema luminoasă, folosită implicit. Alb și negru se potrivesc cu orice culoare aleatorie.
      theme: ThemeData(
        // Tema este luminoasă: text închis pe fundal deschis.
        brightness: Brightness.light,

        // Culorile temei: primary colorează butonul plutitor, iar onPrimary iconița de pe el. Bara de
        // sus folosește culoarea surface, care aici rămâne albă, cea implicită.
        colorScheme: const ColorScheme.light(
          primary: Colors.white,
          onPrimary: Colors.black,
          secondary: Colors.white,
          onSecondary: Colors.black,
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
          secondary: Colors.black,
          onSecondary: Colors.white,
        ),
      ),

      // Ecranul afișat când pornește aplicația.
      home: const HomeScreen(),
    );
  }
}
