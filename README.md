# Hello Random Color

[![Flutter](https://img.shields.io/badge/dynamic/yaml?url=https%3A%2F%2Fraw.githubusercontent.com%2Feduhoratiu%2Fhello_random_color%2Fmain%2Fpubspec.yaml&query=%24.environment.flutter&label=Flutter&color=02569B)](https://flutter.dev/)
![Platform](https://img.shields.io/badge/platforms-android%20%7C%20web-lightgrey)
[![Build Flutter Web](https://github.com/eduhoratiu/hello_random_color/actions/workflows/build-flutter-web.yml/badge.svg)](https://github.com/eduhoratiu/hello_random_color/actions/workflows/build-flutter-web.yml)
[![Github Code Size](https://img.shields.io/github/languages/code-size/eduhoratiu/hello_random_color)](https://github.com/eduhoratiu/hello_random_color)
[![GitHub Commits](https://badgen.net/github/commits/eduhoratiu/hello_random_color/main)](https://github.com/eduhoratiu/hello_random_color/commits/main)
[![GitHub License](https://img.shields.io/github/license/eduhoratiu/hello_random_color)](https://github.com/eduhoratiu/hello_random_color/blob/main/LICENSE)

O aplicație Flutter mică, dar completă: afișează o culoare aleatorie și codul ei, de exemplu `#1A2B3C`. Un buton alege o culoare nouă, cu o trecere animată, iar din bara de sus poți vedea culoarea pe tot ecranul, poți copia codul ei sau poți deschide pagina aplicației.

Este un pas mai departe față de un "Hello World": aplicația își amintește ceva (culoarea afișată) și se reconstruiește când acel ceva se schimbă. Pe parcurs întâlnim starea, navigarea între ecrane, animațiile, clipboard-ul și pachete descărcate de pe pub.dev.

README-ul este o a doua cale de a învăța Flutter, pe lângă ce facem la curs: înveți Flutter construind aplicația. Citește-l cu codul deschis alături, în folderul `lib/`.

Poți încerca aplicația direct în browser, fără să instalezi nimic: https://hellorandomcolor.eduhoratiu.com/

<img src="readme-assets/screenshot-iphone-se.png" alt="Aplicația pe un telefon: ecranul umplut cu o culoare, codul culorii în mijloc și butonul plutitor din dreapta jos" width="20%" hspace="10"> <img src="readme-assets/screenshot-windows-chrome.png" alt="Aplicația în Chrome, pe Windows: aceeași culoare pe toată fereastra, cu bara de sus albă" width="60%">

## Cuprins

- [Ce înveți din această aplicație](#ce-înveți-din-această-aplicație)
- [Fișierele aplicației](#fișierele-aplicației)
- [Pornirea: main și MaterialApp](#pornirea-main-și-materialapp)
- [Constructorii primari](#constructorii-primari)
- [Starea: StatefulWidget și setState](#starea-statefulwidget-și-setstate)
- [Ecranul principal](#ecranul-principal)
- [Bara de sus și meniul](#bara-de-sus-și-meniul)
- [Navigarea la al doilea ecran](#navigarea-la-al-doilea-ecran)
- [Copierea codului: async și await](#copierea-codului-async-și-await)
- [Deschiderea unei adrese web](#deschiderea-unei-adrese-web)
- [Culorile](#culorile)
- [Animația](#animația)
- [Testele](#testele)
- [Cum rulezi aplicația](#cum-rulezi-aplicația)
- [Publicarea pe web](#publicarea-pe-web)
- [Încearcă și tu](#încearcă-și-tu)
- [Construită cu](#construită-cu)
- [Contribuie](#contribuie)
- [Mai departe](#mai-departe)
- [Licență](#licență)

## Ce înveți din această aplicație

- **Starea**: un `StatefulWidget` își amintește culoarea afișată, iar `setState` îi spune lui Flutter să reconstruiască ecranul.
- **Navigarea**: `Navigator.push` deschide al doilea ecran, iar butonul Back apare singur.
- **Animația**: `AnimatedContainer` trece treptat de la o culoare la alta, fără cod de animație scris de noi.
- **Codul asincron**: `async` și `await`, la copierea în clipboard și la deschiderea unei adrese web.
- **Pachete de pe pub.dev**: `material_ui` și `url_launcher`, adăugate în `pubspec.yaml`.
- **Constructorii primari**, forma nouă și scurtă a constructorilor din Dart.
- **Codul organizat** în ecrane, widget-uri, funcții ajutătoare și fișiere cu texte, plus teste automate.

## Fișierele aplicației

```
lib/
  main.dart                     pornește aplicația: main și HelloRandomColorApp, cu temele
  common/
    strings.dart                textele afișate în aplicație
    urls.dart                   adresele web
  screens/
    home_screen.dart            ecranul principal, cu bara de sus și meniul
    color_preview_screen.dart   ecranul de previzualizare: culoarea pe tot ecranul
  utils/
    color_utils.dart            culoarea aleatorie, culoarea de contrast și codul culorii
    utils.dart                  mesajele SnackBar și deschiderea adreselor web
  widgets/
    color_display.dart          widget-ul care afișează culoarea, cu animație
test/
  widget_test.dart              testele aplicației
```

Fiecare fișier are un singur rol. **Ecranele** (`screens/`) sunt paginile aplicației, **widget-urile** (`widgets/`) sunt bucăți de interfață folosite în ecrane, iar **`utils/`** conține funcții ajutătoare, fără interfață.

Textele și adresele stau în `common/`, nu împrăștiate prin cod. Dacă vrei să schimbi un text, știi unde îl găsești, iar mai târziu aplicația se poate traduce mai ușor. Le importăm cu un prefix:

```dart
import 'common/strings.dart' as strings;
```

Apoi scriem `strings.appName`, nu doar `appName`. Prefixul arată imediat de unde vine un nume, ca `import * as strings from './strings.js'` din JavaScript.

## Pornirea: main și MaterialApp

```dart
void main() {
  runApp(const HelloRandomColorApp());
}
```

`main` doar pornește aplicația, cu widget-ul rădăcină `HelloRandomColorApp`. Acesta întoarce un `MaterialApp`, care pregătește tot ce le trebuie widget-urilor Material: tema, direcția textului și navigarea între ecrane.

```dart
return MaterialApp(
  debugShowCheckedModeBanner: false,
  title: strings.appName,
  theme: ThemeData(brightness: Brightness.light, colorScheme: const ColorScheme.light(...)),
  darkTheme: ThemeData(brightness: Brightness.dark, colorScheme: const ColorScheme.dark(...)),
  home: const HomeScreen(),
);
```

- `debugShowCheckedModeBanner: false` ascunde eticheta roșie "DEBUG".
- `title` este numele aplicației folosit de sistem: titlul tab-ului în browser sau numele din lista aplicațiilor deschise pe Android. Numele de sub iconița de pe telefon vine din proiectul Android, nu de aici.
- `theme` și `darkTheme` sunt cele două teme. Flutter o alege singur pe cea potrivită, în funcție de modul ales pe telefon sau în browser: luminos sau întunecat.
- `home` este primul ecran.

**Culorile temei.** Un `ColorScheme` dă culori pe roluri, nu pe widget-uri: `primary` este culoarea principală, iar `onPrimary` este culoarea textului și a iconițelor desenate peste ea. Widget-urile Material își iau culorile de aici. Butonul plutitor folosește `primaryContainer`, care ia valoarea lui `primary` când nu o setăm. Bara de sus folosește `surface`, pe care nu am schimbat-o: albă în tema luminoasă, gri foarte închis în cea întunecată. Am ales alb și negru pentru că se potrivesc cu orice culoare aleatorie.

**`context`.** Metoda `build` primește un `context`, de tip `BuildContext`, care arată locul widget-ului în arborele de widget-uri. Cu el, un widget găsește lucrurile pregătite mai sus în arbore, de `MaterialApp`: tema prin `Theme.of(context)`, navigarea prin `Navigator.push(context, ...)` și mesajele prin `ScaffoldMessenger.of(context)`. De aceea aceste apeluri primesc `context`. Într-un `State`, același `context` este și o proprietate, așa că îl putem folosi și în alte metode, ca în `_onAppBarAction`.

## Constructorii primari

Un widget are aproape mereu un constructor. Forma clasică, pe care o vei întâlni în mult cod Flutter, seamănă cu Java:

```dart
class ColorDisplay extends StatelessWidget {
  const ColorDisplay({super.key, required this.color});

  final Color color;
  ...
}
```

Versiunile noi de Dart au o formă mai scurtă, **constructorul primar**, scris direct în antetul clasei, după numele ei. Aplicația folosește această formă, de aceea cere cel puțin Dart 3.14 (vezi `environment` din `pubspec.yaml`):

```dart
class const ColorDisplay({
  super.key,

  /// Culoarea afișată.
  required final Color color,
}) extends StatelessWidget {
  /// Creează widget-ul care afișează culoarea.
  this;
  ...
}
```

- **`class const ColorDisplay(...)`** declară clasa și, în același timp, constructorul ei. `const` permite ca widget-ul să fie o constantă creată la compilare, când toți parametrii lui sunt constanți.
- **`super.key`** primește parametrul opțional `key` și îl trimite clasei părinte, `StatelessWidget`. Orice widget public ar trebui să-l accepte.
- **`required final Color color`** este un **declaring parameter**, adică un parametru care declară și un câmp: datorită lui `final`, devine și câmpul `color` al clasei. Nu mai scriem separat `final Color color;`. `required` îl face obligatoriu: `ColorDisplay()` fără culoare este o eroare.
- **`this;`** este locul constructorului primar în corpul clasei. Aici îl folosim doar ca să-i scriem comentariul.

Cele două forme fac exact același lucru. Regula `use_declaring_parameters` din `analysis_options.yaml` ne cere declaring parameters acolo unde se poate, în loc de `this.color` și un câmp separat.

## Starea: StatefulWidget și setState

Un `StatelessWidget` nu are date proprii care se schimbă: afișează ce primește prin constructor și ce găsește prin `context`, de exemplu tema. Ecranul principal, în schimb, trebuie să-și **amintească** culoarea afișată și să se **reconstruiască** când ea se schimbă. Asta se numește **stare** (state).

Un widget cu stare are două clase:

```dart
class const HomeScreen({super.key}) extends StatefulWidget {
  this;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Color _randomColor;
  ...
}
```

- **`HomeScreen`**, widget-ul propriu-zis, care nu se schimbă. Rolul lui este să creeze, cu `createState`, obiectul care ține starea.
- **`_HomeScreenState`**, starea. Ea are câmpul `_randomColor` și metoda `build`. Flutter păstrează acest obiect cât timp ecranul există în aplicație, chiar și când e acoperit de alt ecran, oricât de des s-ar apela `build`.

`_` din fața unui nume îl face **privat**: se vede doar în fișierul lui. Seamănă cu `private` din Java, dar la nivel de fișier, nu de clasă: de aceea `_HomeScreenState` poate folosi `_AppBar`, aflat în același fișier. `late` înseamnă că `_randomColor` primește valoarea mai târziu, nu la declarare. Dacă îl citim înainte să primească o valoare, aplicația dă eroare.

```dart
@override
void initState() {
  super.initState();
  _shuffleColor(changeState: false);
}

void _shuffleColor({bool changeState = true}) {
  _randomColor = color_utils.randomColor();
  if (changeState) setState(() {});
}
```

- **`initState`** se apelează o singură dată, când se creează starea, înainte de primul `build`. Aici alegem prima culoare.
- **`setState`** îi spune lui Flutter că starea s-a schimbat, iar Flutter reconstruiește ecranul, adică apelează din nou `build`, care desenează noua culoare. Fără `setState`, câmpul s-ar schimba, dar ecranul nu.
- În `initState` nu apelăm `setState`, fiindcă ecranul nici nu a fost desenat încă: primul `build` vine oricum imediat după.

## Ecranul principal

```
Scaffold                      scheletul ecranului
  appBar: _AppBar             bara de sus, cu titlul, un buton și meniul
  body: ColorDisplay          culoarea, cu codul ei în mijloc
  floatingActionButton:
    FloatingActionButton      butonul care alege o culoare nouă
```

`Scaffold` este scheletul unui ecran Material: are locuri pregătite pentru bara de sus, conținut și butonul plutitor. Butonul plutitor folosește varianta mare, `FloatingActionButton.large`, iar la apăsare apelează `_shuffleColor`.

`tooltip` este textul care apare când ții mouse-ul deasupra butonului, sau când ții degetul apăsat pe el, pe telefon. Este și textul pe care îl citesc cititoarele de ecran, folosite de persoanele cu deficiențe de vedere.

## Bara de sus și meniul

Bara de sus este un widget propriu, `_AppBar`, care întoarce un `AppBar` cu titlul, butonul de previzualizare (un ochi) și meniul cu trei puncte. Acțiunile sunt valorile unui `enum`:

```dart
enum _AppBarActions { colorPreview, copy, about }
```

`_AppBar` nu face nimic singur: primește funcția `onAction` și o apelează cu acțiunea aleasă. Ce înseamnă fiecare acțiune decide ecranul principal, în `_onAppBarAction`, cu un `switch`. Bara afișează, ecranul decide. Dacă adaugi o valoare în `enum` și uiți să o tratezi în `switch`, analizorul îți arată o eroare, iar aplicația nu pornește până nu o tratezi.

**De ce `preferredSize`?** `Scaffold` trebuie să cunoască înălțimea barei de sus înainte s-o deseneze, ca să poată așeza conținutul sub ea. De aceea, `appBar` acceptă doar un `PreferredSizeWidget`, un widget care își spune dinainte mărimea. `AppBar` își știe singur înălțimea, dar `_AppBar`, care doar îl învelește, trebuie să o declare:

```dart
class const _AppBar(...) extends StatelessWidget implements PreferredSizeWidget {
  ...
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
```

`implements` funcționează ca în Java: clasa promite că are tot ce cere `PreferredSizeWidget`, aici getter-ul `preferredSize`. `kToolbarHeight` este înălțimea standard a unei bare de sus, 56 de pixeli logici. Un pixel logic are aproximativ aceeași mărime vizibilă pe orice ecran, oricât de dens ar fi acesta, așa că bara arată la fel pe un telefon și pe un monitor.

## Navigarea la al doilea ecran

```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => ColorPreviewScreen(color: _randomColor),
  ),
);
```

`Navigator` ține ecranele aplicației ca pe o stivă de cărți. `push` pune un ecran nou deasupra, iar butonul Back îl scoate și te întoarce la cel de dedesubt. `MaterialPageRoute` construiește ecranul nou, cu funcția `builder`, și animația de trecere spre el.

Ecranul nou primește culoarea prin constructor, ca pe orice parametru. `ColorPreviewScreen` întoarce un `Scaffold` fără `body`: fundalul și bara de sus au aceeași culoare, așa că se văd doar culoarea și butonul Back. Butonul Back nu l-am scris noi: `AppBar` îl adaugă singur când există un ecran în spate.

## Copierea codului: async și await

```dart
case _AppBarActions.copy:
  (() async {
    final messengerState = ScaffoldMessenger.of(context);
    final colorCode = color_utils.toHexString(_randomColor);
    try {
      await Clipboard.setData(ClipboardData(text: colorCode));
      utils.showSnackBar(messengerState, strings.copiedSnack(colorCode));
    } catch (error) {
      utils.showSnackBar(messengerState, strings.copiedErrorSnack(colorCode));
    }
  }());
```

Copierea în clipboard nu se întâmplă pe loc: aplicația cere sistemului să copieze textul și primește răspunsul puțin mai târziu. `Clipboard.setData` întoarce un `Future`, o promisiune că rezultatul va veni, ca `Promise` din JavaScript. `await` așteaptă rezultatul fără să blocheze aplicația.

- **`(() async { ... }())`** este o funcție fără nume, scrisă și apelată pe loc. Am ales-o pentru că `_onAppBarAction` nu este `async`, iar `await` trebuie să stea într-o funcție `async`. Așa, doar cazul `copy` devine asincron. În JavaScript, același tipar se numește IIFE: `(async () => { ... })()`.
- **`try` și `catch`** prind o eroare a clipboard-ului, ca în Java și JavaScript. Fie că reușește, fie că nu, utilizatorul vede un mesaj.
- **`ScaffoldMessenger` se ia înainte de `await`.** După `await`, ecranul s-ar putea să fi fost închis între timp, iar `context` să nu mai fie valid. Analizorul te avertizează dacă folosești `context` după `await`.

Mesajul este un **SnackBar**, bara scurtă care apare jos pe ecran și dispare singură. `showSnackBar` din `utils.dart` ascunde întâi mesajul vechi și apoi îl afișează pe cel nou. Pentru asta folosește `..`, **cascada** din Dart, care apelează mai multe metode pe același obiect:

```dart
messengerState
  ..removeCurrentSnackBar()
  ..showSnackBar(snackBar);
```

## Deschiderea unei adrese web

Opțiunea About din meniu deschide pagina aplicației de pe GitHub. Flutter nu știe singur să deschidă browserul, așa că folosim un **pachet**, `url_launcher`, de pe [pub.dev](https://pub.dev/), depozitul de pachete Dart și Flutter, ca npm pentru JavaScript sau Maven pentru Java. Tot de acolo vin și widget-urile Material, din pachetul `material_ui`, care se actualizează separat de Flutter. Pachetele de care are nevoie aplicația se trec în `pubspec.yaml`:

```yaml
dependencies:
  url_launcher: ^6.3.3
```

`flutter pub get` îl descarcă, iar apoi îl importăm ca pe orice alt pachet. `launchUrlExternal` din `utils.dart` apelează `launchUrl` din pachet, care deschide adresa în afara aplicației, de obicei în browser. Dacă nu reușește, `launchUrl` întoarce `false`, iar noi afișăm un mesaj de eroare. Mai rar, o eroare apare ca excepție; pe aceea nu o tratăm aici.

## Culorile

Funcțiile pentru culori stau în `utils/color_utils.dart`.

- **`randomColor`** creează o culoare din patru numere: opacitatea (alfa) 255, adică deloc transparentă, apoi roșu, verde și albastru, fiecare un număr aleatoriu între 0 și 255, dat de `Random` din `dart:math`.
- **`contrastColor`** întoarce negru sau alb, oricare se vede mai bine pe culoarea dată. Flutter estimează, cu `ThemeData.estimateBrightnessForColor`, dacă o culoare este deschisă sau închisă. Așa, codul culorii se poate citi pe orice fundal.
- **`toHexString`** scrie codul culorii în baza 16 (hexazecimal), ca în CSS: `#` urmat de câte două cifre pentru roșu, verde și albastru. `toARGB32` dă culoarea ca un singur număr, `& 0xFFFFFF` păstrează doar partea de culoare, fără opacitate, `toRadixString(16)` scrie numărul în baza 16, `padLeft` adaugă zerouri în față până la 6 cifre, iar `toUpperCase` face literele mari, ca în `#1A2B3C`.

## Animația

```dart
return AnimatedContainer(
  duration: const Duration(seconds: 1),
  color: color,
  ...
);
```

`AnimatedContainer` este un `Container` care se animă singur. Când `build` îl construiește din nou cu altă culoare, nu sare direct la ea, ci trece treptat de la culoarea veche la cea nouă, în timpul dat de `duration`. Noi doar schimbăm culoarea cu `setState`; animația o face Flutter. `ColorDisplay` este un `StatelessWidget`, deci nu ține minte nimic. Animația merge totuși, pentru că `AnimatedContainer` are în interior propria stare, în care păstrează culoarea veche până termină trecerea. La fel se animă și alte proprietăți ale lui: mărimea, marginile, alinierea.

`width: double.infinity` și `height: double.infinity` îi cer să fie cât de mare se poate, adică să umple tot ecranul, sub bara de sus.

**`!`.** Stilul textului vine din `Theme.of(context).textTheme.headlineLarge!`. În Dart, o valoare al cărei tip are `?` poate fi null, iar `headlineLarge` are tipul `TextStyle?`. `!` îi spune compilatorului că știm sigur că valoarea nu e null; dacă totuși e, aplicația dă eroare.

## Testele

`test/widget_test.dart` pornește aplicația fără telefon sau browser și verifică ce afișează: titlul și un cod de culoare la pornire, apoi că un cod de culoare apare și după apăsarea butonului plutitor. Testele rulează cu `flutter test` și, la fiecare publicare, pe GitHub. Dacă un test nu trece, aplicația nu se publică.

## Cum rulezi aplicația

Ai nevoie de [Flutter](https://docs.flutter.dev/get-started/install) și de [VS Code](https://code.visualstudio.com/), cu extensia Flutter.

### Codul

Fă un **fork** al acestui repository (butonul **Fork** de pe GitHub), adică o copie în contul tău, și clonează fork-ul pe calculator. Dacă vrei doar să citești și să rulezi codul, îl poți clona direct:

```
git clone https://github.com/eduhoratiu/hello_random_color.git
```

sau îl poți descărca, de pe GitHub, cu **Code > Download ZIP**.

### În VS Code

1. Deschide folderul `hello_random_color` cu **File > Open Folder**. Când VS Code îți propune extensiile recomandate pentru proiect, acceptă.
2. Alege dispozitivul în bara de jos, în dreapta: **Chrome**, **Edge** sau telefonul tău.
3. Pornește aplicația cu **F5**. Prima pornire durează mai mult; următoarele sunt rapide.

### Din terminal

Comenzile `flutter` se rulează din folderul aplicației, unde se află `pubspec.yaml`:

```
flutter pub get
flutter run -d chrome
```

`flutter pub get` descarcă pachetele, iar `-d` alege dispozitivul (device).

### Pe telefonul Android

Pe telefon, în **Setări > Despre telefon**, apasă de 7 ori pe **Numărul versiunii** (pe unele telefoane, în **Informații software**), apoi activează **Depanare USB** în **Opțiuni pentru dezvoltatori**. Conectează telefonul prin USB, acceptă întrebarea de pe telefon și verifică cu `flutter devices` că Flutter îl vede. Apoi alege-l în VS Code și apasă **F5**. Dacă nu apare, `flutter doctor` îți spune ce lipsește.

### Hot reload și hot restart

- **Hot reload**, la fiecare salvare (**Ctrl+S**), sau `r` în terminal: încarcă codul nou și apelează din nou `build`, păstrând starea, adică și culoarea afișată.
- **Hot restart**, cu **Ctrl+Shift+F5**, sau `R` în terminal: pornește aplicația din nou, de la `main`, și pierde starea.

### Comenzi utile

| Comandă | Ce face |
| --- | --- |
| `flutter doctor` | Verifică instalarea Flutter și ce lipsește. |
| `flutter analyze` | Caută probleme în cod, după regulile din `analysis_options.yaml`. |
| `dart format .` | Aranjează automat codul. |
| `flutter test` | Rulează testele din `test/`. |
| `flutter build web` | Construiește versiunea pentru web, în `build/web/`. |
| `flutter build apk` | Construiește versiunea pentru Android. |
| `flutter clean` | Șterge fișierele generate, când ceva nu mai funcționează. |

## Publicarea pe web

La fiecare `push` pe ramura `main`, GitHub rulează automat fișierul `.github/workflows/build-flutter-web.yml`: instalează Flutter, verifică codul cu `flutter analyze`, rulează testele, construiește versiunea web și o publică pe [GitHub Pages](https://pages.github.com/), la https://hellorandomcolor.eduhoratiu.com/. Dacă un pas nu reușește, aplicația publicată rămâne cea de dinainte. Rezultatul fiecărei rulări apare în tab-ul **Actions** al repository-ului, iar insigna "Build Flutter Web" de sus arată ultima rulare.

## Încearcă și tu

Fă modificările de mai jos una câte una, cu aplicația pornită. După fiecare exercițiu, readu codul la forma inițială (**Ctrl+Z** sau **Discard Changes** în panoul Source Control).

1. **Schimbă animația.** Înlocuiește `seconds: 1` cu `milliseconds: 200` în `ColorDisplay`, apoi cu `seconds: 3`. Care îți place mai mult?
2. **Hot reload și starea.** Fă ca `randomColor` să întoarcă mereu `Colors.red` și salvează. Analizorul îți spune că `_random` nu mai e folosit; e doar un avertisment. De ce nu se schimbă culoarea de pe ecran? Apasă butonul plutitor, apoi încearcă hot restart.
3. **Uită de setState.** Șterge rândul `if (changeState) setState(() {});` din `_shuffleColor`, păstrând doar atribuirea, și apasă butonul plutitor. De ce nu se mai schimbă nimic pe ecran? Apoi salvează fișierul (hot reload). Ce culoare apare acum și de ce?
4. **Numără culorile.** Afișează, sub codul culorii, câte culori au fost alese:
   1. Adaugă în `_HomeScreenState` câmpul `int _count = 0;` și fă hot restart (**Ctrl+Shift+F5**).
   2. Mărește `_count` în `_shuffleColor`.
   3. Adaugă în `ColorDisplay` parametrul `required final int count` și pune în `child` un `Column` cu două `Text`-uri: codul culorii și `'$count'`. Dă-i lui `Column` `mainAxisSize: MainAxisSize.min`, ca să rămână în mijloc. Analizorul arată acum o eroare în `HomeScreen`, pentru că lipsește `count`; o rezolvi la pasul următor.
   4. În `build` din `_HomeScreenState`, trimite valoarea: `ColorDisplay(color: _randomColor, count: _count)`.

   De ce numărătoarea pornește de la 1? Ce se întâmplă fără `mainAxisSize`? Ce arată numărătoarea după un hot reload și ce arată după un hot restart?
5. **Adaugă o opțiune în meniu.** Adaugă valoarea `share` în `_AppBarActions`. Ce spune analizorul despre `switch`? Un al doilea mesaj spune că `share` nu e încă folosit; dispare când o tratezi în `switch`, chiar dacă opțiunea nu apare încă în meniu. Tratează noua valoare, de exemplu cu un SnackBar care afișează codul culorii, și adaugă un `PopupMenuItem` pentru ea, cu textul pus în `strings.dart`.
6. **Fără preferredSize.** Șterge `implements PreferredSizeWidget` și getter-ul `preferredSize` din `_AppBar`. Ce eroare apare în `HomeScreen`?
7. **context după await.** În cazul `copy`, înlocuiește `messengerState` din primul `showSnackBar` cu `ScaffoldMessenger.of(context)`. Analizorul te avertizează să nu folosești `BuildContext` după `await`; mesajul pomenește și o verificare `mounted`, pe care nu o folosim aici. De aceea am luat `messengerState` înainte de `await`.
8. **Schimbă tema.** Pune în `ColorScheme.light` culoarea `surface: Colors.amber`. Ce se schimbă? Apoi treci browserul sau telefonul pe modul întunecat.
9. **Cere ajutorul AI.** Cere unui asistent AI să-ți explice diferența dintre `StatelessWidget` și `StatefulWidget`, pe exemplul acestei aplicații. Apoi cere-i să transforme `ColorPreviewScreen` într-un `StatefulWidget` care își schimbă culoarea la atingere. Verifică dacă propunerea folosește corect `setState`.
10. **Rulează testele.** Rulează `flutter test`. Apoi schimbă `homeScreenTitle` din `strings.dart` și rulează din nou. De ce nu mai trece primul test? Ce se întâmplă dacă schimbi doar `appName`?

## Construită cu

- [Flutter](https://flutter.dev/), pentru aplicații pe orice ecran, dintr-o singură bază de cod.
- [material_ui](https://pub.dev/packages/material_ui), widget-urile Material Design.
- [url_launcher](https://pub.dev/packages/url_launcher), pentru deschiderea adreselor web.
- [Visual Studio Code](https://code.visualstudio.com/), editorul de cod.
- [GitHub Actions](https://github.com/features/actions) și [GitHub Pages](https://pages.github.com/), pentru construirea și publicarea versiunii web.

## Contribuie

Ai găsit o greșeală sau ai o idee? Deschide un [issue pe GitHub](https://github.com/eduhoratiu/hello_random_color/issues). Pull request-urile sunt binevenite.

## Mai departe

Documentația oficială Flutter este în limba engleză:

- [Adding interactivity](https://docs.flutter.dev/ui/interactivity), starea, `StatefulWidget` și `setState`.
- [Navigation and routing](https://docs.flutter.dev/ui/navigation), trecerea de la un ecran la altul.
- [Animate the properties of a container](https://docs.flutter.dev/cookbook/animation/animated-container), `AnimatedContainer` pas cu pas.
- [Use themes to share colors and font styles](https://docs.flutter.dev/cookbook/design/themes), temele și `ColorScheme`.
- [Asynchronous programming](https://dart.dev/libraries/async/async-await), `Future`, `async` și `await` în Dart.
- [Constructors](https://dart.dev/language/constructors), constructorii din Dart, inclusiv constructorii primari.

## Licență

Codul este publicat sub licența MIT. Textul complet se află în fișierul [LICENSE](LICENSE).
