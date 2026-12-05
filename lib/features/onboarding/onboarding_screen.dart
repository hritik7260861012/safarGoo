import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/brand_logo.dart';
import '../../core/widgets/illustrations.dart';
import '../../services/app_settings_scope.dart';

/// Three-slide introduction shown on first launch.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  static const int _slideCount = 3;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await AppSettingsScope.of(context).completeOnboarding();
    if (!mounted) return;
    context.go(AppRoutes.home);
  }

  void _next() {
    if (_index == _slideCount - 1) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: AppConstants.medium,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final bool isDesktop = MediaQuery.sizeOf(context).width >= 850;

    final List<_Slide> slides = <_Slide>[
      _Slide(
        titleKey: 'onboarding.slide1.title',
        bodyKey: 'onboarding.slide1.body',
        icon: Icons.travel_explore_rounded,
      ),
      _Slide(
        titleKey: 'onboarding.slide2.title',
        bodyKey: 'onboarding.slide2.body',
        icon: Icons.map_outlined,
      ),
      _Slide(
        titleKey: 'onboarding.slide3.title',
        bodyKey: 'onboarding.slide3.body',
        icon: Icons.key_rounded,
      ),
    ];

    final Widget art = OnboardingArt(
      index: _index,
      height: isDesktop ? 460 : 300,
    );

    final Widget copy = AnimatedSwitcher(
      duration: AppConstants.medium,
      child: Column(
        key: ValueKey<int>(_index),
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            l10n.get(
              'onboarding.step',
              params: <String, String>{
                'current': '${_index + 1}',
                'total': '$_slideCount',
              },
            ),
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.get(slides[_index].titleKey),
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.get(slides[_index].bodyKey),
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );

    final Widget dots = Row(
      children: <Widget>[
        for (int i = 0; i < _slideCount; i++)
          AnimatedContainer(
            duration: AppConstants.fast,
            margin: const EdgeInsets.only(right: AppSpacing.xs),
            height: 6,
            width: i == _index ? 26 : 8,
            decoration: BoxDecoration(
              color: i == _index
                  ? theme.colorScheme.primary
                  : theme.colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
      ],
    );

    final Widget actions = Row(
      children: <Widget>[
        TextButton(
          onPressed: _index == _slideCount - 1 ? null : _finish,
          child: Text(l10n.get('onboarding.skip')),
        ),
        const Spacer(),
        AppButton(
          label: _index == _slideCount - 1
              ? l10n.get('onboarding.getStarted')
              : l10n.get('onboarding.next'),
          icon: _index == _slideCount - 1
              ? Icons.arrow_forward_rounded
              : Icons.chevron_right_rounded,
          onPressed: _next,
        ),
      ],
    );

    return Scaffold(
      body: SafeArea(
        child: isDesktop
            ? Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.xxl),
                    child: Row(
                      children: <Widget>[
                        Expanded(flex: 5, child: art),
                        const SizedBox(width: AppSpacing.xxl),
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              const BrandLogo(markSize: 40),
                              const SizedBox(height: AppSpacing.xl),
                              copy,
                              const SizedBox(height: AppSpacing.xl),
                              dots,
                              const SizedBox(height: AppSpacing.xl),
                              actions,
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        const BrandLogo(markSize: 34, compact: true),
                        const Spacer(),
                        TextButton(
                          onPressed: _index == _slideCount - 1 ? null : _finish,
                          child: Text(l10n.get('onboarding.skip')),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Expanded(
                      child: PageView.builder(
                        controller: _controller,
                        itemCount: _slideCount,
                        onPageChanged: (int index) =>
                            setState(() => _index = index),
                        itemBuilder: (BuildContext context, int index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              OnboardingArt(index: index, height: 260),
                              const SizedBox(height: AppSpacing.lg),
                              Text(
                                l10n.get(
                                  'onboarding.step',
                                  params: <String, String>{
                                    'current': '${index + 1}',
                                    'total': '$_slideCount',
                                  },
                                ),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.primary,
                                  letterSpacing: 1.4,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                l10n.get(slides[index].titleKey),
                                style: theme.textTheme.headlineSmall,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                l10n.get(slides[index].bodyKey),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: <Widget>[
                        dots,
                        const Spacer(),
                        AppButton(
                          label: _index == _slideCount - 1
                              ? l10n.get('onboarding.getStarted')
                              : l10n.get('onboarding.next'),
                          icon: Icons.chevron_right_rounded,
                          onPressed: _next,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _Slide {
  const _Slide({
    required this.titleKey,
    required this.bodyKey,
    required this.icon,
  });

  final String titleKey;
  final String bodyKey;
  final IconData icon;
}
