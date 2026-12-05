import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_empty_state.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/illustrations.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/car.dart';

/// Demonstration car detail page.
class CarDetailsScreen extends StatelessWidget {
  const CarDetailsScreen({super.key, required this.carId});

  final String carId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Car? car = DemoData.carById(carId);

    if (car == null) {
      return ResponsiveContainer(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxl),
        child: AppEmptyState(
          icon: Icons.directions_car_outlined,
          title: l10n.get('cars.details.notFound.title'),
          message: l10n.get('cars.details.notFound.body'),
          action: AppButton(
            label: l10n.get('cars.details.back'),
            icon: Icons.arrow_back_rounded,
            onPressed: () => context.go(AppRoutes.cars),
          ),
        ),
      );
    }

    final ThemeData theme = Theme.of(context);
    final bool isDesktop = MediaQuery.sizeOf(context).width >= 950;

    final Widget gallery = Column(
      children: <Widget>[
        CarArt(
          categoryId: car.categoryId,
          height: isDesktop ? 320 : 220,
          badge: AppBadge(
            label: l10n.get('common.demoData'),
            tone: AppBadgeTone.accent,
            dense: true,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: <Widget>[
            Expanded(
              child: _GalleryThumb(
                label: l10n.get('cars.details.interior'),
                categoryId: car.categoryId,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _GalleryThumb(
                label: l10n.get('cars.details.dashboard'),
                categoryId: car.categoryId,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: _GalleryThumb(
                label: l10n.get('cars.details.rear'),
                categoryId: car.categoryId,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.get('cars.details.galleryNote'),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );

    final Widget summary = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.get('cars.details.back'),
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: AppSpacing.xxs),
        Text(l10n.get(car.nameKey), style: theme.textTheme.headlineLarge),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: <Widget>[
            AppBadge(
              label: l10n.get('home.categories.${car.categoryId}'),
              tone: AppBadgeTone.primary,
            ),
            AppBadge(
              label: l10n.get(
                'home.featured.seats',
                params: <String, String>{'count': '${car.seats}'},
              ),
              tone: AppBadgeTone.neutral,
            ),
            AppBadge(
              label: l10n.get(car.fuelLabelKey),
              tone: AppBadgeTone.neutral,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.md),
          color: theme.colorScheme.primary.withValues(alpha: 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.get('cars.details.price'),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.get(
                  'cars.details.priceValue',
                  params: <String, String>{'price': '${car.demoPricePerDay}'},
                ),
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                l10n.get('cars.details.priceNote'),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        AppButton(
          label: l10n.get('cars.details.book'),
          icon: Icons.event_available_outlined,
          expand: true,
          onPressed: () => context.go(
            '${AppRoutes.booking}?car=${car.id}',
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        AppButton(
          label: l10n.get('cars.details.back'),
          icon: Icons.arrow_back_rounded,
          variant: AppButtonVariant.text,
          onPressed: () => context.go(AppRoutes.cars),
        ),
      ],
    );

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          DemoNotice(
            message: l10n.get('cars.details.galleryNote'),
            dense: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(flex: 6, child: gallery),
                const SizedBox(width: AppSpacing.xl),
                Expanded(flex: 4, child: summary),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                gallery,
                const SizedBox(height: AppSpacing.lg),
                summary,
              ],
            ),
          const SizedBox(height: AppSpacing.xl),
          _SpecsGrid(car: car),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('cars.details.description'),
            child: Text(
              l10n.get(
                'cars.details.descriptionBody',
                params: <String, String>{
                  'category': l10n.get('home.categories.${car.categoryId}'),
                  'seats': '${car.seats}',
                },
              ),
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.7),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('cars.details.features'),
            child: Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: <Widget>[
                _Feature(
                  icon: Icons.ac_unit_rounded,
                  label: l10n.get('cars.details.ac'),
                ),
                _Feature(
                  icon: Icons.airline_seat_recline_normal_rounded,
                  label: l10n.get(
                    'home.featured.seats',
                    params: <String, String>{'count': '${car.seats}'},
                  ),
                ),
                _Feature(
                  icon: Icons.local_gas_station_outlined,
                  label: l10n.get(car.fuelLabelKey),
                ),
                _Feature(
                  icon: Icons.settings_input_component_outlined,
                  label: l10n.get(car.transmissionLabelKey),
                ),
                _Feature(
                  icon: Icons.luggage_outlined,
                  label: l10n.get('cars.details.overview'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppSectionCard(
            title: l10n.get('cars.details.owner'),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                CircleAvatar(
                  radius: 22,
                  backgroundColor:
                      theme.colorScheme.primary.withValues(alpha: 0.12),
                  child: Icon(
                    Icons.storefront_outlined,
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
                        l10n.get('cars.details.ownerName'),
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.get('cars.details.ownerNote'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryThumb extends StatelessWidget {
  const _GalleryThumb({required this.label, required this.categoryId});

  final String label;
  final String categoryId;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Stack(
      children: <Widget>[
        CarArt(categoryId: categoryId, height: 84),
        Positioned(
          left: 8,
          bottom: 8,
          right: 8,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _SpecsGrid extends StatelessWidget {
  const _SpecsGrid({required this.car});

  final Car car;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<(String, String, IconData)> specs = <(String, String, IconData)>[
      (
        l10n.get('cars.details.seats'),
        l10n.get(
          'home.featured.seats',
          params: <String, String>{'count': '${car.seats}'},
        ),
        Icons.airline_seat_recline_normal_rounded,
      ),
      (
        l10n.get('cars.details.fuel'),
        l10n.get(car.fuelLabelKey),
        Icons.local_gas_station_outlined,
      ),
      (
        l10n.get('cars.details.transmission'),
        l10n.get(car.transmissionLabelKey),
        Icons.settings_input_component_outlined,
      ),
      (
        l10n.get('cars.details.ac'),
        car.ac ? l10n.get('home.featured.acYes') : l10n.get('common.noResults'),
        Icons.ac_unit_rounded,
      ),
      (
        l10n.get('cars.details.category'),
        l10n.get('home.categories.${car.categoryId}'),
        Icons.category_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final int columns = Responsive.gridColumns(
          constraints.maxWidth,
          mobile: 2,
          tablet: 3,
          desktop: 5,
          wide: 5,
        );
        final double itemWidth = Responsive.gridItemWidth(
          constraints.maxWidth,
          columns: columns,
        );
        return Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: specs
              .map(
                ((String, String, IconData) spec) => SizedBox(
                  width: itemWidth,
                  child: AppCard(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          spec.$3,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          spec.$1,
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          spec.$2,
                          style: Theme.of(context).textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(growable: false),
        );
      },
    );
  }
}

class _Feature extends StatelessWidget {
  const _Feature({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 15, color: theme.colorScheme.primary),
          const SizedBox(width: 6),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}
