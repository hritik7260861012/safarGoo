# SAFARGOO — Development Guide

Practical conventions and workflows for working on the SAFARGOO Flutter app.

---

## 1. Prerequisites

| Tool | Version used in Phase 1 |
| --- | --- |
| Flutter | 3.50.1 |
| Dart | 3.14.0 |
| Android SDK | Platform 36 (Platform 35 also required by the `jni` module) |
| JDK | Bundled with Flutter / Java 17 target |
| Browser | Chrome or Edge for web runs |

Phase 1 targets **Android and web** only. There is no iOS, macOS, Linux or
Windows desktop target in the project.

## 2. First-time setup

```bash
flutter pub get
flutter analyze
flutter test
```

Run on a device:

```bash
flutter devices
flutter run -d chrome
flutter run -d <android-device-id>
```

If Chrome is unavailable, use Edge:

```bash
flutter run -d edge
```

## 3. Everyday commands

```bash
# Static analysis
flutter analyze

# All tests
flutter test

# A single test file
flutter test test/navigation_test.dart

# A single test by name
flutter test test/navigation_test.dart --plain-name "Narrow phone layout"

# Web build
flutter build web

# Android debug build
flutter build apk --debug

# Clean when Gradle caches misbehave
flutter clean
flutter pub get
```

## 4. Coding conventions

### Imports

Use the UI package that this Flutter version supports:

```dart
import 'package:material_ui/material_ui.dart';
```

Do **not** use `package:flutter/material.dart`; it is deprecated in this
toolchain.

Order imports: Dart/package imports first, then relative imports, with a blank
line between groups.

### Types

The project uses explicit types for clarity, including local variables:

```dart
final AppLocalizations l10n = AppLocalizations.of(context);
final ThemeData theme = Theme.of(context);
```

Prefer `final`, `const` and immutable models.

### Strings

Never hard-code user-visible text in a widget. Add a key to both localization
maps and read it with `l10n.get('feature.key')`.

### Spacing and colour

Use tokens:

```dart
const SizedBox(height: AppSpacing.md);
BorderRadius.circular(AppRadius.lg);
Theme.of(context).colorScheme.primary;
```

Do not use `withOpacity`; use `withValues(alpha: ...)`.

### Responsive layout

Use `Responsive` helpers and `LayoutBuilder` rather than screen-width checks
scattered through the code:

```dart
final bool isMobile = Responsive.isMobile(context);
```

Breakpoints:

| Name | Width |
| --- | --- |
| Mobile | 320–599 |
| Tablet | 600–849 |
| Desktop | 850+ |
| Wide | 1200+ |

When a row contains long text, wrap the text in `Flexible` or `Expanded` and
provide `overflow: TextOverflow.ellipsis` or allow wrapping. The test suite
treats any RenderFlex overflow as a failure at 320 px.

## 5. Adding a new screen

1. Create `lib/features/<feature>/<name>_screen.dart`.
2. Use `ResponsiveContainer` for page padding and max width.
3. Use `AppPageHeader` for the page title and actions.
4. Add the route to `lib/core/constants/app_routes.dart`.
5. Register it in `lib/app/app_router.dart`. Public screens go inside the
   `ShellRoute`; dashboards go at the top level.
6. Add all copy to both localization maps.
7. Add the route to the narrow-phone matrix in `test/navigation_test.dart`.
8. Run `flutter analyze` and `flutter test`.

## 6. Adding a dashboard module

1. Open the relevant `lib/features/dashboards/*_dashboard_screen.dart`.
2. Add a `DashboardModule` to the `modules` list with a unique `id`, a
   localization key, an icon and a builder.
3. Build the body from the shared dashboard widgets (`DashboardTable`,
   `DashboardStatsGrid`, `DashboardFormCard`, `DashboardLinkList`,
   `DashboardSettingsList`, etc.).
4. Add the module label and body strings to both locales.
5. Wrap demo content in `DemoNotice` where appropriate.

## 7. Adding demo data

- Put fictional content in `lib/core/data/demo_data.dart`.
- Use localization keys for names and labels where the content is user-facing.
- Mark it clearly as demo in the UI.
- Never add real phone numbers, emails, personal data or claims of live
  availability.

## 8. Adding localization keys

1. Add the key to `app_localizations_en.dart`.
2. Add the same key to `app_localizations_hi.dart`.
3. Keep `{placeholder}` names identical in both values.
4. Run `flutter test test/localization_test.dart`.

The parity test fails if either map is missing a key, has an empty value, or
uses different placeholders.

## 9. Theming

- Light and dark themes are built in `lib/core/theme/app_theme.dart`.
- Prefer `Theme.of(context)` values in widgets.
- Check new screens in both themes.
- The theme preference is persisted by `AppSettingsController`.

## 10. Testing guidelines

- Add unit tests for pure logic (validators, formatting, calculations).
- Add widget tests for new routes and interactive states.
- Keep the 320 px overflow matrix up to date; it is the cheapest way to catch
  mobile layout regressions.
- Use `initialLocation` to open a route directly:

```dart
await tester.pumpWidget(
  SafargooApp(
    settings: AppSettingsController(),
    initialLocation: AppRoutes.home,
  ),
);
await tester.pumpAndSettle();
```

- Set the viewport when testing breakpoints:

```dart
tester.view.physicalSize = const Size(320, 640);
tester.view.devicePixelRatio = 1.0;
addTearDown(tester.view.resetPhysicalSize);
addTearDown(tester.view.resetDevicePixelRatio);
```

## 11. Troubleshooting

### `flutter build apk` asks for NDK 28.2.13676358

Phase 1 has no native code, so `ndkVersion` is intentionally not pinned in
`android/app/build.gradle.kts`. If a future dependency needs the NDK, install a
complete NDK rather than leaving an empty folder in the SDK.

### `platforms;android-35` is missing

`shared_preferences_android` pulls in the `jni` Gradle module, which compiles
against Platform 35. Install it with the current Android CLI:

```powershell
& "$env:LOCALAPPDATA\Android\Sdk\cmdline-tools\latest\bin\android.exe" sdk install "platforms;android-35"
```

The legacy `sdkmanager` wrapper may reject the package name on newer SDK tools.

### Kotlin incremental cache cannot close

Windows file locking can break `compileDebugKotlin`. The project sets:

```properties
kotlin.incremental=false
kotlin.compiler.execution.strategy=in-process
```

in `android/gradle.properties`. If the error persists, run `flutter clean` and
rebuild.

### Workspace is read-only

On Windows, grant modify rights to the project folder:

```powershell
icacls "D:\saafrGo" /grant "$env:USERNAME:(OI)(CI)M"
```

### Web build succeeds but no Chrome

Builds do not need a browser. For `flutter run`, use Edge with `-d edge`.

## 12. Phase discipline

Phase 1 is UI-only. Do not add:

- Firebase or any authentication backend.
- OTP flows.
- Database writes or booking submission.
- Payment processing.
- Promo-code logic.
- Google Maps or paid map SDKs.
- Admin/Master Admin public registration.
- Invented support contacts.
- Fake production data presented as real.

Do not begin Phase 2 work until it has been explicitly approved.

## 13. Definition of a healthy change

Before handing off:

```bash
flutter analyze     # no issues
flutter test        # all tests pass
flutter build web   # succeeds
```

For Android changes, also run:

```bash
flutter build apk --debug
```

Report the real results; never claim a build or test passed without running it.
