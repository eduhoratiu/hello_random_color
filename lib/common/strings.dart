// Copyright 2023-2026 eduhoratiu (https://eduhoratiu.com/)
// Use of this source code is governed by the MIT license that can be
// found in the LICENSE file.

/// Textele din interfața aplicației, adunate într-un singur loc, ca să fie ușor de găsit și de
/// schimbat.
library;

/// Numele aplicației, afișat de sistem.
const String appName = 'Hello Random Color';

/// Titlul din bara de sus a ecranului principal.
const String homeScreenTitle = 'Hello Random Color';

/// Textul ajutător al butonului de previzualizare.
const String colorPreviewActionTooltip = 'Color preview';

/// Opțiunea din meniu care copiază codul culorii.
const String copyAction = 'Copy color code';

/// Opțiunea din meniu care deschide pagina aplicației.
const String aboutAction = 'About this Hello World app';

/// Textul ajutător al butonului plutitor.
const String homeFabTooltip = 'Next random color';

/// Mesajul afișat după copierea codului culorii; $value pune codul în text, ca ${value} din
/// JavaScript.
String copiedSnack(String value) => '$value copied to clipboard';

/// Mesajul afișat când copierea nu reușește.
String copiedErrorSnack(String value) => 'Copy to clipboard failed: $value';

/// Mesajul afișat când o adresă web nu se poate deschide.
String openUrlErrorSnack(String url) => 'Failed to open $url';
