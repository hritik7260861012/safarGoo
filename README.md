# SAFARGOO

**All-India car rental and travel discovery platform — Phase 1 UI preview.**

SAFARGOO is a Flutter application for Android and the web that previews a premium
car-rental and travel-discovery experience. Phase 1 is deliberately **UI-only**:
it demonstrates the brand, navigation, five role dashboards, localization and
responsive layout without connecting to any live service.

> **Phase 1 status:** every screen is a design preview. There is no
> authentication, database, booking engine, payment gateway, promo engine or
> maps integration. Demonstration content is labelled as such throughout the
> app, and no support phone number, email address or WhatsApp contact is
> invented.

---

## Table of contents

- [What is included](#what-is-included)
- [What is intentionally not included](#what-is-intentionally-not-included)
- [Screens and routes](#screens-and-routes)
- [Design system](#design-system)
- [Localization](#localization)
- [Demo data](#demo-data)
- [Getting started](#getting-started)
- [Verification](#verification)
- [Project structure](#project-structure)
- [Documentation](#documentation)
- [Phase 2](#phase-2)

---

## What is included

- **Brand identity** — SAFARGOO wordmark, custom vector road mark, offline
  illustration system (no stock photography or external image hosting).
- **Public experience** — splash, three-slide onboarding, marketing home,
  trip search, car listing with filters and sorting, car details, booking form,
  booking history, profile, notifications, settings, about, support and legal
  pages.
- **Authentication preview** — login, registration and forgot-password forms
  with validation and clearly labelled demo behaviour. Nothing is submitted.
- **Five role workspaces** — Customer, Car Owner, Partner, Admin and Master
  Admin dashboards, each with its own accent, modules, charts, tables and forms.
- **Localization** — complete English and Hindi string maps with parameter
  interpolation and a persisted language preference.
- **Theming** — light and dark Material 3 themes, persisted theme preference.
- **Responsive layout** — mobile (320–599), tablet (600–849) and desktop
  (850+) navigation and content grids.
- **Testing** — validator unit tests, localization parity tests, route render
  tests and a 320 px narrow-phone overflow matrix.

## What is intentionally not included

| Area | Phase 1 behaviour |
| --- | --- |
| Authentication / OTP | Forms validate locally only; no account is created or verified. |
| Database / API | No backend calls. All content is local demo data. |
| Booking submission | Review dialog is a preview; nothing is persisted. |
| Payments | Not implemented. |
| Admin pricing backend | Rate forms are UI previews; no pricing is stored. |
| Promo codes | Not implemented. |
| Maps | No Google Maps or paid map SDK; destinations are illustrative. |
| Notifications | Local list with local read state only. |
| Support contacts | No phone, email or WhatsApp is invented. |
| Admin registration | Admin and Master Admin have no public registration route. |

## Screens and routes

| Route | Screen | Notes |
| --- | --- | --- |
| `/splash` | Splash | Branded launch screen, then onboarding or home. |
| `/onboarding` | Onboarding | Three slides, skippable. |
| `/` | Home | Hero, trip search, categories, featured cars, destinations, info sections. |
| `/cars` | Car listing | Search, category filter, sort, empty state. |
| `/cars/:id` | Car details | Gallery, specifications, features, owner card, price summary. |
| `/booking` | Booking | Validated form and review dialog (preview only). |
| `/booking-history` | Booking history | Status filters and demo bookings. |
| `/profile` | Profile | Editable local demo profile. |
| `/notifications` | Notifications | Demo inbox with local read state. |
| `/settings` | Settings | Language, theme, preview notification toggles, legal links. |
| `/about` | About | Mission, values and Phase 1 scope. |
| `/support` | Support | Help centre, FAQ and service-status notes. |
| `/terms` | Terms | Placeholder legal copy. |
| `/privacy` | Privacy | Placeholder legal copy. |
| `/login` | Login | Local validation only. |
| `/register` | Register | Local validation only. |
| `/forgot-password` | Forgot password | Local validation only. |
| `/dashboard/customer` | Customer dashboard | Bookings, history, search, profile, support. |
| `/dashboard/car-owner` | Car owner dashboard | Fleet, add car, availability, requests, earnings. |
| `/dashboard/partner` | Partner dashboard | Tasks, booking assistance, customers, activity. |
| `/dashboard/admin` | Admin dashboard | Users, cars, bookings, categories, rates, reports. |
| `/dashboard/master-admin` | Master Admin dashboard | Admins, permissions, activity, configuration, audit. |

Unknown routes render a branded not-found page.

## Design system

| Token | Value |
| --- | --- |
| Primary | `#0D6B5C` |
| Primary dark | `#084C42` |
| Accent | `#FFB547` |
| Background | `#F7F9F8` |
| Surface | `#FFFFFF` |
| Text | `#1C2522` |
| Muted text | `#64716B` |
| Spacing scale | 4, 8, 12, 16, 24, 32, 48, 64 |
| Radius scale | 8, 12, 16, 20, 28, pill |

Typography uses **Poppins** for Latin text and **Hind** as the Devanagari
fallback. Both families are bundled in `assets/fonts/`, so the app renders
offline without downloading fonts at runtime.

## Localization

- Supported locales: **English (`en`)** and **Hindi (`hi`)**.
- Strings live in `lib/core/localization/app_localizations_en.dart` and
  `app_localizations_hi.dart`.
- Both maps must contain exactly the same keys; a test enforces parity and
  placeholder consistency.
- The selected language is stored locally with `shared_preferences`.
- Use `AppLocalizations.of(context).get('some.key')` and
  `get('key', params: {'name': 'value'})` for interpolation.

## Demo data

`lib/core/data/demo_data.dart` contains categories, cars, destinations,
notifications and bookings. All of it is fictional demonstration content and is
labelled with the in-app **UI preview** / **demo** notices. It must not be
mistaken for live inventory, pricing or availability.

## Getting started

### Prerequisites

- Flutter 3.50.x with Dart 3.14.x
- Android SDK with Platform 36 (Platform 35 is required transitively by the
  `jni` module used by `shared_preferences_android`)
- A web browser or an Android emulator/device

### Install and run

```bash
flutter pub get
flutter run -d chrome     # web (use -d edge if Chrome is unavailable)
flutter run -d android    # Android device or emulator
```

### Checks

```bash
flutter analyze
flutter test
```

### Builds

```bash
flutter build web
flutter build apk --debug
```

Build outputs:

- `build/web/`
- `build/app/outputs/flutter-apk/app-debug.apk`

## Verification

Phase 1 was verified with the following commands:

| Command | Result |
| --- | --- |
| `flutter pub get` | Dependencies resolved. |
| `flutter analyze` | No issues found. |
| `flutter test` | 68 tests passed. |
| `flutter build web` | Built `build/web`. |
| `flutter build apk --debug` | Built `app-debug.apk`. |

## Project structure

```text
lib/
├── app/                     # App widget and GoRouter configuration
├── core/
│   ├── config/              # Static feature flags and app metadata
│   ├── constants/           # Routes, spacing, radius, breakpoints
│   ├── data/                # Clearly labelled demo data
│   ├── localization/        # English/Hindi string maps and delegate
│   ├── theme/               # Colours, text styles, Material 3 themes
│   ├── utils/               # Responsive helpers and validators
│   └── widgets/             # Design-system components and illustrations
├── features/                # Screens grouped by feature
├── models/                  # Immutable domain models
├── services/                # Settings persistence and localization service
└── shared/widgets/          # Public shell, navigation, dashboard framework
test/                        # Unit, localization and widget tests
docs/                        # Architecture, guide and phase report
```

## Documentation

- [docs/PHASE_1_REPORT.md](docs/PHASE_1_REPORT.md) — deliverables, verification
  and known limitations.
- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — layers, routing, state and
  dashboard framework.
- [docs/DEVELOPMENT_GUIDE.md](docs/DEVELOPMENT_GUIDE.md) — conventions,
  workflows and troubleshooting.
- [CHANGELOG.md](CHANGELOG.md) — release history.

## Phase 2

Phase 2 has **not** been started. It will be scoped only after explicit
approval. Likely candidates include authentication, a real inventory API,
booking persistence, payments, maps and a support channel — but none of these
are claimed or implemented in Phase 1.
#   s a f a r G o o  
 