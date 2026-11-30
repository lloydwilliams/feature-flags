# hello_app

A minimal Flutter app: a logo, a "Hello" heading, a name field and a
**Say Hello** button that shows `Hello <name>!`. Tapping the button with an
empty (or whitespace-only) name shows "Please enter your name." under the field
instead of a greeting.

## Changing the logo

The logo is a placeholder. Replace `assets/images/logo.png` with your own image,
keeping the same file name (a square PNG works best; it is shown 120 px tall),
then rebuild the app. To use a different name or format, update both the
`assets:` entry in `pubspec.yaml` and the `Image.asset` path in `lib/main.dart`.

## Running

```bash
./run-hello-app.sh
```

This boots the `sample_flutter` Android emulator if no device is attached
(set `AVD_NAME` to use another one), then runs `flutter pub get` and
`flutter run`. Extra arguments go to `flutter run`, e.g.
`./run-hello-app.sh --release`. Tests run with `flutter test`.
