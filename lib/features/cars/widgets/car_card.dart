import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_badge.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/illustrations.dart';
import '../../../models/car.dart';

/// A reusable vehicle card used on the home page, listing and dashboard.
class CarCard extends StatelessWidget {
  const CarCard({
    super.key,
    required this.car,
    required this.onTap,
    this.showDemoBadge = true,
    this.artHeight = 156,
  });

  final Car car;
  final VoidCallback onTap;
  final bool showDemoBadge;
  final double artHeight;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return AppCard(
      padding: EdgeInsets.zero,
      onTap: onTap,
      semanticLabel: l10n.get(car.nameKey),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          CarArt(
            categoryId: car.categoryId,
            height: artHeight,
            borderRadius: 0,
            badge: showDemoBadge
                ? AppBadge(
                    label: l10n.get('common.demoData'),
                    tone: AppBadgeTone.accent,
                    dense: true,
                  )
                : null,
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.get(car.nameKey),
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    AppBadge(
                      label: l10n.get(
                        'home.categories.${car.categoryId}',
                      ),
                      tone: AppBadgeTone.neutral,
                      dense: true,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xxs,
                  children: <Widget>[
                    _SpecItem(
                      icon: Icons.airline_seat_recline_normal_rounded,
                      label: l10n.get(
                        'home.featured.seats',
                        params: <String, String>{'count': '${car.seats}'},
                      ),
                    ),
                    _SpecItem(
                      icon: Icons.local_gas_station_outlined,
                      label: l10n.get(car.fuelLabelKey),
                    ),
                    _SpecItem(
                      icon: Icons.settings_input_component_outlined,
                      label: l10n.get(car.transmissionLabelKey),
                    ),
                    _SpecItem(
                      icon: Icons.ac_unit_rounded,
                      label: car.ac
                          ? l10n.get('home.featured.acYes')
                          : l10n.get('common.notConnected'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.get(
                          'cars.details.priceValue',
                          params: <String, String>{
                            'price': '${car.demoPricePerDay}',
                          },
                        ),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Text(
                      l10n.get('common.viewDetails'),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecItem extends StatelessWidget {
  const _SpecItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
