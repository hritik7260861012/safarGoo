import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/data/demo_data.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../core/widgets/responsive_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../features/cars/widgets/category_card.dart';
import '../../../models/car_category.dart';

/// The "browse by category" grid.
class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: ResponsiveContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SectionHeader(
              eyebrow: l10n.get('home.categories.eyebrow'),
              title: l10n.get('home.categories.title'),
              subtitle: l10n.get('home.categories.subtitle'),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = Responsive.gridColumns(
                  constraints.maxWidth,
                  mobile: 1,
                  tablet: 2,
                  desktop: 3,
                  wide: 4,
                );
                final double itemWidth = Responsive.gridItemWidth(
                  constraints.maxWidth,
                  columns: columns,
                );
                return Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: DemoData.categories
                      .map(
                        (CarCategory category) => SizedBox(
                          width: itemWidth,
                          child: CategoryCard(
                            category: category,
                            onTap: () => context.go(
                              '${AppRoutes.cars}?category=${category.id}',
                            ),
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
