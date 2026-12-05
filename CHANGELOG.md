# Changelog

All notable changes to SAFARGOO are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the project uses [Semantic Versioning](https://semver.org/).

---

## [1.0.0] — 2026-12-04

### Added

#### Foundation

- Flutter project for Android and web with package name `safargoo` and
  application ID `com.safargoo.safargoo`.
- Material 3 design system with the SAFARGOO palette, 4 px spacing scale,
  radius tokens and responsive breakpoints.
- Light and dark themes.
- Bundled offline fonts: Poppins (Latin) and Hind (Devanagari), with OFL
  licences.
- Custom brand mark, wordmark and offline vector illustration system.

#### Navigation

- `go_router` configuration with a shared public shell and standalone
  dashboard routes.
- Responsive header, footer, drawer, mobile bottom navigation and language
  selector.
- Branded error screen for unknown routes.

#### Public screens

- Splash and three-slide onboarding.
- Marketing home with hero, trip search, categories, featured cars,
  destinations, how-it-works, why-SAFARGOO, support and about sections.
- Car listing with filters, sorting and empty state.
- Car details with gallery, specifications, features, owner and pricing.
- Booking form with validation, price preview and review dialog.
- Booking history with status filters.
- Profile with editable demo fields and role preview.
- Notifications inbox with local read state.
- Settings with language, theme, notification toggles and legal links.
- About, support, terms and privacy pages.
- Login, registration and forgot-password forms with validation.

#### Dashboards

- Customer dashboard: stats, activity, chart, bookings, history, search,
  profile, notifications and support.
- Car Owner dashboard: fleet, add car, availability, requests and earnings.
- Partner dashboard: tasks, booking assistance, customers, overview and
  activity.
- Admin dashboard: users, customers, cars, bookings, categories, global and
  category rates, reports and platform settings.
- Master Admin dashboard: admin accounts, permissions, activity, configuration
  and audit log.

#### Localization and state

- Complete English and Hindi string maps (330+ keys) with parameter
  interpolation.
- Persisted locale, theme mode and onboarding completion via
  `shared_preferences`.
- Explicit `AppConfig` flags marking all backend services as disconnected.

#### Quality

- Unit tests for all validators.
- Localization key-parity and placeholder tests.
- Route and dashboard render tests.
- Responsive overflow matrix from 320 px to 1440 px.
- Language-switch and unknown-route tests.
- Documentation: README, Phase 1 report, architecture and development guide.

### Changed

- Replaced the Flutter template counter app with the SAFARGOO application
  entry point.
- Updated web metadata (`index.html`, `manifest.json`) with SAFARGOO branding
  and theme colours.
- Removed the NDK pin from the Android Gradle config because Phase 1 has no
  native code.
- Disabled Kotlin incremental compilation on Windows to avoid cache-close
  failures.

### Fixed

- RenderFlex overflows found by the responsive tests:
  - Header wordmark on 320 px screens.
  - Long badges in cards and wraps.
  - Hero feature chips at narrow widths.
  - Trip-search note/button row at narrow widths.
  - Notification type/time row at narrow widths.
  - Login remember/forgot-password row at narrow widths.
  - Support response badge replaced with readable body text.
  - About/footer brand logo inside constrained artwork.

### Known limitations

- UI-only preview: no authentication, backend, database, booking submission,
  payments, promo codes or maps.
- All inventory, bookings, users, earnings and reports are fictional demo data.
- No real support phone, email or WhatsApp contact is provided.
- Admin and Master Admin have no public registration route.
- Imagery is illustrative vector art, not real photography.

### Verification

| Command | Result |
| --- | --- |
| `flutter pub get` | Resolved. |
| `flutter analyze` | No issues found. |
| `flutter test` | 68 tests passed. |
| `flutter build web` | Built `build/web`. |
| `flutter build apk --debug` | Built `app-debug.apk`. |

---

## [Unreleased]

Phase 2 has not started. Scope will be defined after explicit approval.
