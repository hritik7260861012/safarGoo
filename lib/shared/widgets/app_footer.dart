import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/brand_logo.dart';

/// The public website footer. It contains no invented contact details.
class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double width = MediaQuery.sizeOf(context).width;
    final bool isDark = theme.brightness == Brightness.dark;
    final Color background = isDark
        ? const Color(0xFF0A1512)
        : const Color(0xFF073B34);

    final Widget brandColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const BrandLogo(markSize: 38, light: true),
        const SizedBox(height: AppSpacing.md),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 300),
          child: Text(
            l10n.get('footer.tagline'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.72),
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
          ),
          child: Text(
            l10n.get('footer.phase'),
            style: theme.textTheme.labelSmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ),
      ],
    );

    final Widget links = _FooterLinks(
      title: l10n.get('footer.quickLinks'),
      links: <_FooterLinkData>[
        _FooterLinkData(l10n.get('common.home'), AppRoutes.home),
        _FooterLinkData(l10n.get('common.exploreCars'), AppRoutes.cars),
        _FooterLinkData(l10n.get('common.profile'), AppRoutes.profile),
        _FooterLinkData(l10n.get('common.notifications'), AppRoutes.notifications),
      ],
    );

    final Widget company = _FooterLinks(
      title: l10n.get('footer.company'),
      links: <_FooterLinkData>[
        _FooterLinkData(l10n.get('footer.about'), AppRoutes.about),
        _FooterLinkData(l10n.get('footer.support'), AppRoutes.support),
        _FooterLinkData(l10n.get('common.settings'), AppRoutes.settings),
        _FooterLinkData(
          l10n.get('common.roleDashboards'),
          AppRoutes.customerDashboard,
        ),
      ],
    );

    final Widget legal = _FooterLinks(
      title: l10n.get('footer.legal'),
      links: <_FooterLinkData>[
        _FooterLinkData(l10n.get('footer.terms'), AppRoutes.terms),
        _FooterLinkData(l10n.get('footer.privacy'), AppRoutes.privacy),
      ],
    );

    final Widget contact = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.get('footer.contact'),
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              Icons.support_agent_rounded,
              size: 18,
              color: Colors.white.withValues(alpha: 0.65),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                l10n.get('footer.contactPlaceholder'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withValues(alpha: 0.68),
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.get('footer.disclaimer'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.white.withValues(alpha: 0.5),
            height: 1.5,
          ),
        ),
      ],
    );

    return Container(
      width: double.infinity,
      color: background,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: Responsive.pagePadding(width),
          vertical: AppSpacing.xxl,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppConstants.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    if (constraints.maxWidth >= 1000) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(flex: 3, child: brandColumn),
                          const SizedBox(width: AppSpacing.xl),
                          Expanded(flex: 2, child: links),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(flex: 2, child: company),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(flex: 2, child: legal),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(flex: 3, child: contact),
                        ],
                      );
                    }
                    if (constraints.maxWidth >= 600) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          brandColumn,
                          const SizedBox(height: AppSpacing.xl),
                          Wrap(
                            spacing: AppSpacing.xxl,
                            runSpacing: AppSpacing.xl,
                            children: <Widget>[
                              links,
                              company,
                              legal,
                              SizedBox(width: 260, child: contact),
                            ],
                          ),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        brandColumn,
                        const SizedBox(height: AppSpacing.xl),
                        links,
                        const SizedBox(height: AppSpacing.xl),
                        company,
                        const SizedBox(height: AppSpacing.xl),
                        legal,
                        const SizedBox(height: AppSpacing.xl),
                        contact,
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                Divider(color: Colors.white.withValues(alpha: 0.12)),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.md,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      l10n.get(
                        'footer.copyright',
                        params: <String, String>{
                          'year': '${DateTime.now().year}',
                        },
                      ),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                    Text(
                      '·',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                    ),
                    Text(
                      l10n.get('common.madeInIndia'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLinkData {
  const _FooterLinkData(this.label, this.path);

  final String label;
  final String path;
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.title, required this.links});

  final String title;
  final List<_FooterLinkData> links;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ...links.map(
          (_FooterLinkData link) => Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: TextButton(
              onPressed: () => context.go(link.path),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 32),
                alignment: Alignment.centerLeft,
                foregroundColor: Colors.white.withValues(alpha: 0.7),
                textStyle: theme.textTheme.bodySmall,
              ),
              child: Text(link.label),
            ),
          ),
        ),
      ],
    );
  }
}
