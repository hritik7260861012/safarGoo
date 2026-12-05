import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/data/demo_data.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../../core/widgets/responsive_container.dart';
import '../../../core/widgets/section_header.dart';
import '../../../features/cars/widgets/destination_card.dart';
import '../../../models/destination.dart';

/// The travel inspiration destination grid.
class DestinationsSection extends StatelessWidget {
  const DestinationsSection({super.key});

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
              eyebrow: l10n.get('home.destinations.eyebrow'),
              title: l10n.get('home.destinations.title'),
              subtitle: l10n.get('home.destinations.subtitle'),
            ),
            const SizedBox(height: AppSpacing.lg),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final int columns = Responsive.gridColumns(
                  constraints.maxWidth,
                  mobile: 1,
                  tablet: 2,
                  desktop: 4,
                  wide: 4,
                );
                final double itemWidth = Responsive.gridItemWidth(
                  constraints.maxWidth,
                  columns: columns,
                );
                return Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.md,
                  children: DemoData.destinations
                      .map(
                        (Destination destination) => SizedBox(
                          width: itemWidth,
                          child: DestinationCard(
                            destination: destination,
                            onTap: () => context.go(
                              '${AppRoutes.cars}?destination=${destination.id}',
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
