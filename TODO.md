## TODO - Découplage OCR et Translate

- [x] Lire et comprendre le routing et les dépendances UI (OCR -> Translate)
- [x] Modifier `lib/screens/ocr_screen.dart` : supprimer la traduction automatique pendant le scan (OCR = uniquement OCR)
- [x] Modifier `lib/screens/ocr_screen.dart` : bouton "Translate Text" ouvre la page translate avec le texte OCR en argument
- [x] Modifier `lib/screens/translate_text_screen.dart` : ajouter `initialText` et pré-remplir l’input
- [ ] Valider : `flutter analyze` (il reste un souci déjà existant dans `test/widget_test.dart`)
- [ ] Valider : `flutter run` pour vérifier le flow navigation OCR -> Translate

