# SAFARGOO — Architecture

This document describes how the Phase 1 Flutter application is organised and
where new work should go. Phase 1 is a UI-only preview; the architecture is
structured so that real services can be added in Phase 2 without rewriting the
presentation layer.

---

## 1. Layering

```text
┌──────────────────────────────────────────────────────────┐
│ Presentation                                             │
│  features/  ·  shared/widgets/  ·  core/widgets/         │
├──────────────────────────────────────────────────────────┤
│ Application / navigation                                 │
│  app/app.dart  ·  app/app_router.dart  ·  services/      │
├──────────────────────────────────────────────────────────┤
│ Domain models                                            │
│  models/                                                 │
├──────────────────────────────────────────────────────────┤
│ Data and configuration                                   │
│  core/data/demo_data.dart  ·  core/config/app_config.dart│
└──────────────────────────────────────────────────────────┘
```

Dependency direction is downward only:

- Screens depend on models, design-system widgets and services.
- Shared widgets depend on core tokens and models.
- Core widgets depend only on theme and constants.
- Models have no Flutter UI dependencies (except simple `IconData`/`Color`
  presentation metadata on `UserRole` and `CarCategory`).
- No screen imports another feature's screen; navigation goes through routes.

## 2. Application bootstrap

`lib/main.dart`

1. Initialises the Flutter binding.
2. Loads `SharedPreferences`.
3. Creates `AppSettingsController`.
4. Runs `SafargooApp(settings: settings)`.

`lib/app/app.dart`

- Wraps the router in `AppSettingsScope` so any widget can read settings.
- Rebuilds `MaterialApp.router` when locale or theme changes.
- Clamps text scaling to `0.9–1.3` for layout stability while still respecting
  accessibility settings.
- Accepts an optional `initialLocation` so tests can open a specific route
  without waiting for the splash timer.

`lib/app/app_router.dart`

- Single `GoRouter` factory.
- `initialLocation` defaults to `/splash`.
- Public routes are nested under a `ShellRoute` that renders `PublicShell`.
- Dashboard routes are top-level so they can use their own scaffold.
- `errorBuilder` renders `ErrorScreen` with the attempted path.

## 3. Routing model

Route strings are centralised in `lib/core/constants/app_routes.dart`. Never
hard-code a path in a widget; use `AppRoutes` or `AppRoutes.carDetails(id)`.

Navigation uses `context.go(...)` for top-level destinations and
`context.push(...)` where a back stack is desirable. The public shell resets
its scroll position when the location changes.

## 4. Theming

`lib/core/theme/`

- `app_colors.dart` — brand palette, semantic colours, gradients and the
  category/destination gradient maps.
- `app_text_styles.dart` — the Poppins/Hind typography scale.
- `app_theme.dart` — light and dark `ThemeData` built with Material 3,
  including component themes for inputs, cards, dialogs, buttons and
  navigation.

Rules:

- Read colours from `Theme.of(context).colorScheme` in widgets, not from
  `AppColors` directly, unless the colour is brand-specific (for example a
  gradient).
- Use `AppSpacing` and `AppRadius` tokens instead of magic numbers.
- Use `withValues(alpha: ...)`, not the deprecated `withOpacity`.
- Both themes must remain legible; new widgets should be checked in light and
  dark mode.

## 5. Localization

`lib/core/localization/`

- `app_localizations.dart` — the `AppLocalizations` class, delegate and
  `get(key, params)` interpolation.
- `app_localizations_en.dart` — English source of truth.
- `app_localizations_hi.dart` — Hindi mirror.

Rules:

- Every user-visible string must exist in both maps.
- Keys are flat, dot-separated and grouped by feature (`home.hero.title`,
  `dash.owner.earnings`).
- Placeholders use `{name}` syntax and must match between locales.
- Tests enforce parity, non-empty values and placeholder consistency.
- `LocalizationService` exposes the supported locales and the ordered delegate
  list (app delegate first, then Material/Cupertino/Widgets delegates).

## 6. State management

Phase 1 intentionally avoids a heavy state-management package.

- `AppSettingsController` (`ChangeNotifier`) owns locale, theme mode and
  onboarding completion, and persists them with `shared_preferences`.
- `AppSettingsScope` is an `InheritedNotifier` that exposes the controller to
  the widget tree.
- Screen-local state (form controllers, filters, expanded sections) lives in
  `StatefulWidget`s.
- Demo lists are immutable and held in `DemoData`; screens copy them when they
  need local mutation (for example marking notifications read).

For Phase 2, introduce repositories/services behind interfaces and keep
screens dependent on those interfaces rather than on HTTP clients.

## 7. Design-system widgets

`lib/core/widgets/` contains the reusable, feature-agnostic components:

| Widget | Purpose |
| --- | --- |
| `AppButton` | Primary, secondary, outline and text buttons with loading state. |
| `AppIconButton` | Consistent icon button with tooltip and target size. |
| `AppTextField` | Labelled input with prefix/suffix icons and validation. |
| `AppDropdownField` | Typed dropdown form field. |
| `AppDateField` | Read-only date field backed by the Material date picker. |
| `AppCard` / `AppSectionCard` | Surface and titled section containers. |
| `AppBadge` | Tone-based status pills; wraps safely in narrow layouts. |
| `AppDialog` | Preview dialog and snack-bar helpers. |
| `AppLoader` | Consistent progress indicator. |
| `AppEmptyState` / `AppErrorState` | Friendly empty and error states. |
| `SectionHeader` / `AppPageHeader` | Page and section headings with actions. |
| `DemoNotice` | Explicit "this is a preview" notice. |
| `BrandLogo` / `BrandMark` | Wordmark and custom-painted road mark. |
| `Illustrations` | Offline vector artwork. |
| `ResponsiveContainer` | Max-width and responsive page padding. |

Feature-specific widgets live next to their feature, for example
`features/cars/widgets/car_card.dart`.

## 8. Public shell

`lib/shared/widgets/app_shell.dart`

- `PublicShell` composes `AppHeader`, a scrollable content area, `AppFooter`
  and, on mobile, `AppBottomNavigation`.
- The drawer is provided by `responsive_navigation.dart`.
- `AppHeader` switches between desktop links, tablet login + menu and mobile
  logo + language + menu.
- The header logo is wrapped in `Expanded` + `FittedBox` on non-desktop widths
  so the wordmark cannot overflow at 320 px.

## 9. Dashboard framework

`lib/shared/widgets/`

- `dashboard_scaffold.dart` — shared dashboard shell. It renders a permanent
  sidebar on desktop, a drawer on mobile, a top bar with role identity and the
  selected module body.
- `dashboard_sidebar.dart` — role navigation with module icons and accent.
- `dashboard/dashboard_widgets.dart` — stat cards, bar chart, activity feed,
  quick actions, form card, settings list, upload panel, request list and link
  list.
- `dashboard/dashboard_table.dart` — horizontally scrollable table with status
  pills and two-line cells.
- `dashboard/dashboard_booking_list.dart` — compact booking cards used by the
  customer and owner areas.

Each dashboard is a `StatelessWidget` that declares a `List<DashboardModule>`.
A module is a label key, icon and builder. This keeps role dashboards
declarative and makes adding a module a local change.

## 10. Models

`lib/models/`

- `car_category.dart` — category identity, label key, icon and gradient.
- `car.dart` — vehicle data, specifications, features, owner and demo price.
- `destination.dart` — destination identity and label keys.
- `navigation_item.dart` — shell navigation entries.
- `user_role.dart` — role label/description keys, dashboard path, icon and
  accent colour.
- `notification_item.dart` — demo notification with type and read state.
- `booking_summary.dart` — demo booking with status and label keys.
- `dashboard_module.dart` — dashboard module and supporting value types.

Models are immutable. Where local mutation is needed, `copyWith` is provided.

## 11. Demo data

`lib/core/data/demo_data.dart` is the single source of fictional content:
eight cars, eight destinations, categories, notifications and bookings.

Guidelines:

- Keep all demo content here, not inline in screens.
- Label it with `DemoNotice` or a `dash.demoNotice` caption.
- Never present demo values as live availability, pricing or user records.
- Do not add real personal data, real phone numbers or real email addresses.

## 12. Error and empty states

- Router errors render `ErrorScreen`.
- Lists that can be empty use `AppEmptyState`.
- Failed-load placeholders use `AppErrorState`.
- Destructive or irreversible actions are not implemented in Phase 1; preview
  actions show a dialog or snack bar instead.

## 13. Testing strategy

`test/`

- `validators_test.dart` — pure unit tests for all validators.
- `localization_test.dart` — key parity, non-empty values and placeholder
  consistency.
- `navigation_test.dart` — route rendering, dashboard rendering, responsive
  overflow matrix, language switching and unknown-route handling.
- `widget_test.dart` — home-screen smoke test.

Widget tests inject `initialLocation` and set `tester.view.physicalSize` to
exercise specific breakpoints. Overflow exceptions are treated as failures, so
new screens should be added to the narrow-phone matrix.

## 14. Extension points for Phase 2

- Add repositories under `lib/services/` and expose them through an inherited
  scope or a state-management package.
- Replace `DemoData` reads with repository calls while keeping the same models.
- Add auth guards to the router with `redirect` and a session service.
- Add real form submission behind the existing validated forms.
- Keep `AppConfig` flags in sync with actual connectivity.
- Preserve the design system and localization rules so new screens remain
  consistent.
