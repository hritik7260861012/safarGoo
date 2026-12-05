import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/data/demo_data.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/demo_notice.dart';
import '../../../core/widgets/responsive_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../features/cars/widgets/car_card.dart';
import '../../../models/car.dart';

/// The featured demonstration cars section.
class FeaturedCarsSection extends StatelessWidget {
  const FeaturedCarsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      color: isDark ? Colors.transparent : AppColors.surfaceMuted,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(
              eyebrow: l10n.get('home.featured.eyebrow'),
              title: l10n.get('home.featured.title'),
              subtitle: l10n.get('home.featured.subtitle'),
              action: AppButton(
                label: l10n.get('common.viewAll'),
                icon: Icons.arrow_forward_rounded,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(AppRoutes.cars),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DemoNotice(
              message: l10n.get('home.featured.demoNote'),
              dense: true,
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = Responsive.gridColumns(
                  constraints.maxWidth,
                  mobile: 1,
                  tablet: 2,
                  desktop: 3,
                  wide: 3,
                );
                final double itemWidth = Responsive.gridItemWidth(
                  constraints.maxWidth,
                  columns: columns,
                );
                return Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: DemoData.featuredCars
                      .map(
                        (Car car) => SizedBox(
                          width: itemWidth,
                          child: CarCard(
                            car: car,
                            onTap: () =>
                                context.go(AppRoutes.carDetails(car.id)),
                          ),
                        ),
                      )
                      .toList(growable: false),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
