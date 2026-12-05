import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/widgets/responsive_container.dart';
import 'widgets/category_section.dart';
import 'widgets/destinations_section.dart';
import 'widgets/featured_cars_section.dart';
import 'widgets/home_hero.dart';
import 'widgets/info_sections.dart';
import 'widgets/trip_search_card.dart';

/// The public landing page.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const HomeHero(),
        SearchBand(
          child: ResponsiveContainer(
            child: const TripSearchCard(),
          ),
        ),
        const CategorySection(),
        const FeaturedCarsSection(),
        const DestinationsSection(),
        const HowItWorksSection(),
        const WhyChooseSection(),
        const SupportPreviewSection(),
        const AboutPreviewSection(),
        const SizedBox(height: AppSpacing.xxl),
      ],
    );
  }
}
