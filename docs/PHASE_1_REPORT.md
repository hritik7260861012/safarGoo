# SAFARGOO — Phase 1 Report

**Project:** SAFARGOO — All-India Car Rental and Travel Discovery Platform
**Phase:** 1 (UI preview)
**Status:** Complete, pending approval to begin Phase 2
**Date:** 4 December 2026

---

## 1. Objective

Build a production-quality Flutter UI for Android and the web that establishes
the SAFARGOO brand, information architecture, design system, localization,
responsive navigation and five role-based dashboards — **without** connecting
any backend service. Phase 1 must be honest about what is and is not live.

## 2. Scope delivered

### 2.1 Platform and tooling

- Flutter 3.50.1 / Dart 3.14.0.
- Android and web targets.
- Package name `safargoo`, application ID `com.safargoo.safargoo`.
- Material 3 UI built with `package:material_ui/material_ui.dart` (the
  non-deprecated UI import for this Flutter version).
- Offline fonts: Poppins (Latin) and Hind (Devanagari), with OFL licences
  bundled in `assets/fonts/`.

### 2.2 Brand and design system

- Palette: `#0D6B5C`, `#084C42`, `#FFB547`, `#F7F9F8`, `#FFFFFF`, `#1C2522`,
  `#64716B`.
- 4 px spacing scale from 4 to 64 and radius scale from 8 to pill.
- Light and dark themes with persisted user preference.
- Custom SAFARGOO road-mark logo and an offline vector illustration system
  (`HeroArt`, `CarArt`, `DestinationArt`, `OnboardingArt`) so no stock
  photography or paid assets are required.
- Shared component library: buttons, text fields, dropdowns, date fields,
  cards, badges, dialogs, loaders, empty/error states, section headers, page
  headers, demo notices, responsive containers.

### 2.3 Navigation and routing

`go_router` with a shared public shell (header, footer, mobile bottom
navigation and drawer) and standalone dashboard routes.

Public routes:

`/splash`, `/onboarding`, `/`, `/cars`, `/cars/:id`, `/booking`,
`/booking-history`, `/profile`, `/notifications`, `/settings`, `/about`,
`/support`, `/terms`, `/privacy`, `/login`, `/register`, `/forgot-password`.

Dashboard routes:

`/dashboard/customer`, `/dashboard/car-owner`, `/dashboard/partner`,
`/dashboard/admin`, `/dashboard/master-admin`.

Unknown paths render a branded error screen with a route back home.

### 2.4 Screens

**Public**

- Splash with branded launch treatment and timed hand-off.
- Three-slide onboarding with skip and next controls.
- Marketing home: hero, trip search, categories, featured cars, destinations,
  how-it-works, why-SAFARGOO, support and about sections.
- Car listing with pickup/drop/date/trip filters, category filter, sorting and
  an empty state.
- Car details with gallery, specifications, features, owner card, price
  summary and booking CTA.
- Booking form with validation, price preview and review dialog (preview only).
- Booking history with status filters.
- Profile with editable local fields and a role-dashboard preview.
- Notifications inbox with local read state and mark-all-read.
- Settings with language, theme, notification toggles, legal links and a reset
  action.
- About, support, terms and privacy pages.
- Login, register and forgot-password forms with validation.

**Dashboards**

- **Customer** — overview stats, recent activity, chart, bookings, history,
  quick search, profile links, notifications and support.
- **Car Owner** — fleet table, add-car form, availability date range, booking
  requests, earnings stats and chart.
- **Partner** — assigned tasks, booking assistance, customer assistance,
  booking overview and activity.
- **Admin** — users, customers, cars, bookings, categories, global rates,
  category rates, reports and platform settings.
- **Master Admin** — admin accounts, permission matrix, activity, configuration
  and audit log.

Every dashboard has role-specific accent colours, sidebar/drawer navigation and
clearly labelled demo content.

### 2.5 Localization

- English and Hindi string maps (330+ keys).
- Key parity, non-empty values and placeholder consistency enforced by tests.
- Language switch in the header and settings; preference persisted with
  `shared_preferences`.

### 2.6 State and persistence

- `AppSettingsController` persists locale, theme mode and onboarding completion.
- No account, booking or payment state is persisted.
- `AppConfig` exposes explicit `false` flags for backend, authentication,
  inventory, payments, maps and notifications connectivity.

## 3. Verification

All commands were run from the project root after the final code changes.

| Command | Result |
| --- | --- |
| `flutter pub get` | Resolved successfully. |
| `flutter analyze` | **No issues found.** |
| `flutter test` | **68 tests passed.** |
| `flutter build web` | **Built `build/web`.** |
| `flutter build apk --debug` | **Built `build/app/outputs/flutter-apk/app-debug.apk`.** |

### Test coverage

- **Validators** — required fields, email, Indian mobile formats, password and
  confirmation, PIN code, names in Latin and Devanagari, positive numbers and
  localized interpolation.
- **Localization** — English/Hindi key parity, non-empty values and matching
  interpolation placeholders.
- **Routing and rendering** — every public route and all five dashboards render
  without layout exceptions.
- **Responsive layout** — home and settings at 320, 390, 768 and 1440 px, plus a
  320 px overflow matrix covering all 19 primary routes.
- **Language switching** — switching to Hindi updates visible copy.
- **Error handling** — unknown routes show the branded error page.

## 4. Environment issues resolved during the build

These are recorded so the next developer does not repeat the diagnosis.

1. **Workspace permissions** — the working directory was not writable for the
   current Windows account. Access was granted explicitly before scaffolding.
2. **NDK pin** — the Flutter template pinned `flutter.ndkVersion`
   (`28.2.13676358`), but the local NDK folder was an incomplete stub. Phase 1
   contains no native code or native plugins, so the pin was removed from
   `android/app/build.gradle.kts`.
3. **Android Platform 35** — `shared_preferences_android` depends on the `jni`
   Gradle module, which compiles against Platform 35. The existing folder was
   incomplete, so Platform 35 was installed with the Android CLI.
4. **Kotlin incremental cache** — Windows file locking caused
   `compileDebugKotlin` to fail while closing incremental caches. Kotlin
   incremental compilation is disabled in `android/gradle.properties`
   (`kotlin.incremental=false`, `kotlin.compiler.execution.strategy=in-process`).

None of these changes affect the application behaviour; they make the local
build reproducible.

## 5. Deliberate limitations

- **No photography.** All imagery is vector illustration, labelled as
  illustrative. This avoids fake listing photos and external asset hosting.
- **No live data.** Cars, destinations, bookings, users, earnings and reports
  are fictional demo content.
- **No auth claims.** Login/registration validate locally only. Admin and
  Master Admin have no public registration route.
- **No invented contacts.** Support pages explain that channels will be
  published at launch.
- **No maps.** Destination visuals are illustrative, not geographic.
- **No payments or promo codes.**

## 6. Definition of done

- [x] Brand, design tokens and component library implemented.
- [x] Public shell and all public screens implemented.
- [x] Five role dashboards implemented.
- [x] English and Hindi localization complete and tested.
- [x] Responsive behaviour verified from 320 px to 1440 px.
- [x] `flutter analyze` clean.
- [x] 68 automated tests passing.
- [x] Web build succeeds.
- [x] Android debug APK builds.
- [x] README, architecture, development guide and changelog written.
- [ ] Phase 2 started — **awaiting explicit approval.**

## 7. Recommended Phase 2 starting points

These are suggestions only; none are implemented or claimed in Phase 1.

1. Authentication and role-based access control.
2. Inventory and booking APIs with persistence.
3. Payments and refunds.
4. Maps and geocoding.
5. Real support channels and notification delivery.
6. Admin pricing, promo and reporting backends.
