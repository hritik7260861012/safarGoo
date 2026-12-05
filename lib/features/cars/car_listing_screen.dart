import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/data/demo_data.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_empty_state.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/car.dart';
import '../../models/car_category.dart';
import 'widgets/car_card.dart';

/// Demonstration car listing with category filtering and sorting.
class CarListingScreen extends StatefulWidget {
  const CarListingScreen({
    super.key,
    this.pickup,
    this.drop,
    this.date,
    this.tripType,
    this.initialCategory,
    this.destination,
  });

  final String? pickup;
  final String? drop;
  final String? date;
  final String? tripType;
  final String? initialCategory;
  final String? destination;

  @override
  State<CarListingScreen> createState() => _CarListingScreenState();
}

class _CarListingScreenState extends State<CarListingScreen> {
  String _category = 'all';
  String _sort = 'recommended';

  @override
  void initState() {
    super.initState();
    final String? incoming = widget.initialCategory;
    if (incoming != null &&
        DemoData.categories.any((CarCategory c) => c.id == incoming)) {
      _category = incoming;
    }
  }

  List<Car> get _visibleCars {
    final List<Car> filtered = _category == 'all'
        ? List<Car>.of(DemoData.cars)
        : DemoData.cars
            .where((Car car) => car.categoryId == _category)
            .toList();
    switch (_sort) {
      case 'name':
        filtered.sort(
          (Car a, Car b) => a.nameKey.compareTo(b.nameKey),
        );
      case 'seats':
        filtered.sort((Car a, Car b) => b.seats.compareTo(a.seats));
      default:
        break;
    }
    return filtered;
  }

  void _clearFilters() {
    setState(() {
      _category = 'all';
      _sort = 'recommended';
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final List<Car> cars = _visibleCars;

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.exploreCars'),
            title: l10n.get('cars.listing.title'),
            subtitle: l10n.get('cars.listing.subtitle'),
            actions: <Widget>[
              AppButton(
                label: l10n.get('common.home'),
                icon: Icons.home_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(AppRoutes.home),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          _SearchSummary(
            pickup: widget.pickup,
            drop: widget.drop,
            date: widget.date,
            tripType: widget.tripType,
            destination: widget.destination,
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(
            message: l10n.get('cars.listing.demoNote'),
            dense: true,
          ),
          const SizedBox(height: AppSpacing.lg),
          _FilterBar(
            selectedCategory: _category,
            sort: _sort,
            onCategoryChanged: (String value) =>
                setState(() => _category = value),
            onSortChanged: (String value) => setState(() => _sort = value),
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: <Widget>[
              AppBadge(
                label: l10n.get(
                  'cars.listing.results',
                  params: <String, String>{'count': '${cars.length}'},
                ),
                tone: AppBadgeTone.primary,
              ),
              const Spacer(),
              if (_category != 'all' || _sort != 'recommended')
                TextButton.icon(
                  onPressed: _clearFilters,
                  icon: const Icon(Icons.filter_alt_off_outlined, size: 17),
                  label: Text(l10n.get('cars.listing.clearFilters')),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (cars.isEmpty)
            AppEmptyState(
              icon: Icons.search_off_rounded,
              title: l10n.get('cars.listing.empty.title'),
              message: l10n.get('cars.listing.empty.body'),
              action: AppButton(
                label: l10n.get('cars.listing.clearFilters'),
                icon: Icons.filter_alt_off_outlined,
                onPressed: _clearFilters,
              ),
            )
          else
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
                  children: cars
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
          const SizedBox(height: AppSpacing.lg),
          Text(
            l10n.get('cars.listing.notSpecified'),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchSummary extends StatelessWidget {
  const _SearchSummary({
    this.pickup,
    this.drop,
    this.date,
    this.tripType,
    this.destination,
  });

  final String? pickup;
  final String? drop;
  final String? date;
  final String? tripType;
  final String? destination;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final List<(String, String)> items = <(String, String)>[
      if (pickup != null && pickup!.isNotEmpty)
        (l10n.get('cars.listing.pickup'), pickup!),
      if (drop != null && drop!.isNotEmpty)
        (l10n.get('cars.listing.drop'), drop!),
      if (date != null && date!.isNotEmpty)
        (l10n.get('cars.listing.date'), _formatDate(date!)),
      if (tripType != null && tripType!.isNotEmpty)
        (l10n.get('cars.listing.tripType'), _tripTypeLabel(l10n, tripType!)),
      if (destination != null && destination!.isNotEmpty)
        (l10n.get('common.to'), _destinationLabel(l10n, destination!)),
    ];

    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.get('cars.listing.summary'),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.xs,
            children: items
                .map(
                  ((String, String) item) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        '${item.$1}: ',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Text(
                        item.$2,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
                .toList(growable: false),
          ),
        ],
      ),
    );
  }

  static String _formatDate(String value) {
    final DateTime? parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    return '${parsed.day.toString().padLeft(2, '0')}/'
        '${parsed.month.toString().padLeft(2, '0')}/${parsed.year}';
  }

  static String _tripTypeLabel(AppLocalizations l10n, String value) {
    return switch (value) {
      'roundTrip' => l10n.get('home.search.roundTrip'),
      'local' => l10n.get('home.search.localRental'),
      'outstation' => l10n.get('home.search.outstation'),
      _ => l10n.get('home.search.oneWay'),
    };
  }

  static String _destinationLabel(AppLocalizations l10n, String id) {
    final String key = 'home.destinations.$id';
    return l10n.hasKey(key) ? l10n.get(key) : id;
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.selectedCategory,
    required this.sort,
    required this.onCategoryChanged,
    required this.onSortChanged,
  });

  final String selectedCategory;
  final String sort;
  final ValueChanged<String> onCategoryChanged;
  final ValueChanged<String> onSortChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.get('cars.listing.category'),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Wrap(
          spacing: AppSpacing.xs,
          runSpacing: AppSpacing.xs,
          children: <Widget>[
            ChoiceChip(
              label: Text(l10n.get('common.all')),
              selected: selectedCategory == 'all',
              onSelected: (_) => onCategoryChanged('all'),
            ),
            ...DemoData.categories.map(
              (CarCategory category) => ChoiceChip(
                label: Text(l10n.get(category.nameKey)),
                selected: selectedCategory == category.id,
                onSelected: (_) => onCategoryChanged(category.id),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        SizedBox(
          width: 280,
          child: AppDropdownField<String>(
            label: l10n.get('cars.listing.sort'),
            prefixIcon: Icons.sort_rounded,
            initialValue: sort,
            options: <AppDropdownOption<String>>[
              AppDropdownOption<String>(
                value: 'recommended',
                label: l10n.get('cars.listing.sortRecommended'),
              ),
              AppDropdownOption<String>(
                value: 'name',
                label: l10n.get('cars.listing.sortName'),
              ),
              AppDropdownOption<String>(
                value: 'seats',
                label: l10n.get('cars.listing.sortSeats'),
              ),
            ],
            onChanged: (String? value) => onSortChanged(value ?? 'recommended'),
          ),
        ),
      ],
    );
  }
}
