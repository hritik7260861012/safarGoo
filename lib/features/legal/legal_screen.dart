import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';

/// Renders either the Terms & Conditions or Privacy Policy placeholder copy.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key, required this.isPrivacy});

  final bool isPrivacy;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    final String titleKey =
        isPrivacy ? 'legal.privacy.title' : 'legal.terms.title';
    final String updatedKey =
        isPrivacy ? 'legal.privacy.updated' : 'legal.terms.updated';
    final String bodyKey =
        isPrivacy ? 'legal.privacy.body' : 'legal.terms.body';

    return ResponsiveContainer(
      maxWidth: AppConstants.maxReadingWidth,
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('footer.legal'),
            title: l10n.get(titleKey),
            subtitle: l10n.get(updatedKey),
            onBack: () => context.go(AppRoutes.settings),
            backLabel: l10n.get('common.back'),
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(message: l10n.get('legal.previewNotice'), dense: true),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: SelectableText(
              l10n.get(bodyKey),
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.75),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              AppButton(
                label: l10n.get(
                  isPrivacy ? 'footer.terms' : 'footer.privacy',
                ),
                icon: Icons.description_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () => context.go(
                  isPrivacy ? AppRoutes.terms : AppRoutes.privacy,
                ),
              ),
              AppButton(
                label: l10n.get('common.support'),
                icon: Icons.support_agent_rounded,
                variant: AppButtonVariant.text,
                onPressed: () => context.go(AppRoutes.support),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}
