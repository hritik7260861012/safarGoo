import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/app_date_field.dart';
import '../../../core/widgets/app_dropdown.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/demo_notice.dart';

/// The trip planning card on the home page.
///
/// The form validates input and navigates to the demonstration listing. It does
/// not query inventory or create a booking.
class TripSearchCard extends StatefulWidget {
  const TripSearchCard({super.key});

  @override
  State<TripSearchCard> createState() => _TripSearchCardState();
}

class _TripSearchCardState extends State<TripSearchCard> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _pickup = TextEditingController();
  final TextEditingController _drop = TextEditingController();
  DateTime? _date;
  String _tripType = 'oneWay';

  @override
  void dispose() {
    _pickup.dispose();
    _drop.dispose();
    super.dispose();
  }

  void _search() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final String pickup = _pickup.text.trim();
    final String drop = _drop.text.trim();
    context.go(
      '${AppRoutes.cars}?pickup=${Uri.encodeQueryComponent(pickup)}'
      '${drop.isEmpty ? '' : '&drop=${Uri.encodeQueryComponent(drop)}'}'
      '${_date == null ? '' : '&date=${_date!.toIso8601String()}'}'
      '&tripType=$_tripType',
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isWide = MediaQuery.sizeOf(context).width >= 900;

    final Widget pickup = AppTextField(
      controller: _pickup,
      label: l10n.get('home.search.pickup'),
      hint: l10n.get('home.search.pickupHint'),
      prefixIcon: Icons.trip_origin_rounded,
      textInputAction: TextInputAction.next,
      validator: (String? value) => (value == null || value.trim().isEmpty)
          ? l10n.get('home.search.requiredPickup')
          : null,
    );

    final Widget drop = AppTextField(
      controller: _drop,
      label: l10n.get('home.search.drop'),
      hint: l10n.get('home.search.dropHint'),
      prefixIcon: Icons.place_outlined,
      textInputAction: TextInputAction.next,
    );

    final Widget date = AppDateField(
      label: l10n.get('home.search.travelDate'),
      hint: l10n.get('home.search.selectDate'),
      prefixIcon: Icons.calendar_month_outlined,
      initialValue: _date,
      onChanged: (DateTime value) => setState(() => _date = value),
      validator: (DateTime? value) =>
          value == null ? l10n.get('home.search.requiredDate') : null,
    );

    final Widget tripType = AppDropdownField<String>(
      label: l10n.get('home.search.tripType'),
      prefixIcon: Icons.route_outlined,
      initialValue: _tripType,
      options: <AppDropdownOption<String>>[
        AppDropdownOption<String>(
          value: 'oneWay',
          label: l10n.get('home.search.oneWay'),
        ),
        AppDropdownOption<String>(
          value: 'roundTrip',
          label: l10n.get('home.search.roundTrip'),
        ),
        AppDropdownOption<String>(
          value: 'local',
          label: l10n.get('home.search.localRental'),
        ),
        AppDropdownOption<String>(
          value: 'outstation',
          label: l10n.get('home.search.outstation'),
        ),
      ],
      onChanged: (String? value) =>
          setState(() => _tripType = value ?? 'oneWay'),
    );

    final Widget fields = isWide
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: 3, child: pickup),
              const SizedBox(width: AppSpacing.sm),
              Expanded(flex: 3, child: drop),
              const SizedBox(width: AppSpacing.sm),
              Expanded(flex: 3, child: date),
              const SizedBox(width: AppSpacing.sm),
              Expanded(flex: 2, child: tripType),
            ],
          )
        : Column(
            children: <Widget>[
              pickup,
              const SizedBox(height: AppSpacing.sm),
              drop,
              const SizedBox(height: AppSpacing.sm),
              date,
              const SizedBox(height: AppSpacing.sm),
              tripType,
            ],
          );

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Icon(
                    Icons.edit_road_rounded,
                    color: theme.colorScheme.primary,
                    size: 21,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.get('home.search.title'),
                        style: theme.textTheme.titleMedium,
                      ),
                      Text(
                        l10n.get('home.search.subtitle'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            fields,
            const SizedBox(height: AppSpacing.md),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget note = DemoNotice(
                  message: l10n.get('home.search.demoNote'),
                  dense: true,
                );
                final Widget button = AppButton(
                  label: l10n.get('home.search.button'),
                  icon: Icons.search_rounded,
                  expand: constraints.maxWidth < 460,
                  onPressed: _search,
                );
                if (constraints.maxWidth < 460) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      note,
                      const SizedBox(height: AppSpacing.sm),
                      button,
                    ],
                  );
                }
                return Row(
                  children: <Widget>[
                    Expanded(child: note),
                    const SizedBox(width: AppSpacing.sm),
                    button,
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// A faint band that visually separates the hero from the search card.
class SearchBand extends StatelessWidget {
  const SearchBand({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.surfaceMuted,
      ),
      child: child,
    );
  }
}
