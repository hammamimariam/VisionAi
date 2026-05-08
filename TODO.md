# TODO - Localization replacement

## Step 1: Inventory hardcoded UI strings
- [x] Search `lib/` for hardcoded UI strings (Text widgets / SnackBar / buttons)
- [x] Read current l10n ARB files to see existing keys
- [x] Read `lib/main.dart`, `home_screen.dart`, `onboarding_screen.dart`, `image_picker_widget.dart`

## Step 2: Plan + implement core replacements
- [ ] Replace all hardcoded strings in `lib/screens/home_screen.dart` with `AppLocalizations.of(context)` keys
- [ ] Replace all hardcoded strings in `lib/screens/onboarding_screen.dart` with `AppLocalizations.of(context)` keys
- [ ] Replace all hardcoded strings in `lib/widgets/image_picker_widget.dart` with `AppLocalizations.of(context)` keys


## Step 3: Extend to remaining screens/widgets
- [ ] Replace hardcoded UI strings in: `ocr_screen.dart`, `translate_text_screen.dart`, `label_screen.dart`, `barcode_screen.dart`
- [ ] Replace hardcoded UI strings in: `login_screen.dart`, `main_shell.dart`, `history_screen.dart`, `settings_screen.dart`, `about_screen.dart`

## Step 4: Localization data updates + regeneration
- [ ] Add any missing keys to `lib/l10n/app_en.arb`, `app_fr.arb`, `app_arb`
- [ ] Run `flutter gen-l10n`

## Step 5: Validation
- [ ] Run `flutter analyze`
- [ ] Run `flutter test`

