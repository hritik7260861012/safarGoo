import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/widgets/app_badge.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_page_header.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import '../../core/widgets/responsive_container.dart';
import '../../models/user_role.dart';

/// Demonstration profile page with locally editable fields.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _pin = TextEditingController();
  bool _prefilled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_prefilled) return;
    _prefilled = true;
    final AppLocalizations l10n = AppLocalizations.of(context);
    _name.text = l10n.get('profile.demoName');
    _email.text = l10n.get('profile.demoEmail');
    _mobile.text = l10n.get('profile.demoMobile');
    _address.text = l10n.get('profile.demoAddress');
    _city.text = l10n.get('profile.demoCity');
    _state.text = l10n.get('profile.demoState');
    _pin.text = l10n.get('profile.demoPin');
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _mobile.dispose();
    _address.dispose();
    _city.dispose();
    _state.dispose();
    _pin.dispose();
    super.dispose();
  }

  void _save() {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    showPreviewSnackBar(context, l10n.get('profile.saved'));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);

    final Widget headerCard = AppCard(
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final Widget identity = Row(
            children: <Widget>[
              Stack(
                children: <Widget>[
                  CircleAvatar(
                    radius: 38,
                    backgroundColor:
                        theme.colorScheme.primary.withValues(alpha: 0.12),
                    child: Text(
                      'AS',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: Container(
                      height: 26,
                      width: 26,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.colorScheme.surface,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt_outlined,
                        size: 13,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.get('profile.demoName'),
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.get('profile.demoEmail'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xxs,
                      children: <Widget>[
                        AppBadge(
                          label: l10n.get('role.customer'),
                          tone: AppBadgeTone.primary,
                          dense: true,
                        ),
                        AppBadge(
                          label: l10n.get(
                            'profile.memberSince',
                            params: <String, String>{'year': '2024'},
                          ),
                          tone: AppBadgeTone.neutral,
                          dense: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );

          final Widget actions = Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: <Widget>[
              AppButton(
                label: l10n.get('profile.changePhoto'),
                icon: Icons.add_a_photo_outlined,
                variant: AppButtonVariant.outline,
                onPressed: () =>
                    showPreviewSnackBar(context, l10n.get('profile.photoNotice')),
              ),
              AppButton(
                label: l10n.get('common.editProfile'),
                icon: Icons.edit_outlined,
                onPressed: _save,
              ),
            ],
          );

          if (constraints.maxWidth < 640) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                identity,
                const SizedBox(height: AppSpacing.md),
                actions,
              ],
            );
          }
          return Row(
            children: <Widget>[
              Expanded(child: identity),
              const SizedBox(width: AppSpacing.md),
              actions,
            ],
          );
        },
      ),
    );

    final Widget form = Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          AppSectionCard(
            title: l10n.get('profile.personal'),
            child: Column(
              children: <Widget>[
                AppTextField(
                  controller: _name,
                  label: l10n.get('common.fullName'),
                  prefixIcon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: _mobile,
                  label: l10n.get('common.mobile'),
                  prefixIcon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextField(
                  controller: _email,
                  label: l10n.get('common.email'),
                  prefixIcon: Icons.mail_outline_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppSectionCard(
            title: l10n.get('profile.contact'),
            child: Column(
              children: <Widget>[
                AppTextField(
                  controller: _address,
                  label: l10n.get('common.address'),
                  prefixIcon: Icons.home_outlined,
                  maxLines: 2,
                ),
                const SizedBox(height: AppSpacing.md),
                LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    final List<Widget> fields = <Widget>[
                      AppTextField(
                        controller: _city,
                        label: l10n.get('common.city'),
                        prefixIcon: Icons.location_city_outlined,
                      ),
                      AppTextField(
                        controller: _state,
                        label: l10n.get('common.state'),
                        prefixIcon: Icons.map_outlined,
                      ),
                      AppTextField(
                        controller: _pin,
                        label: l10n.get('common.pincode'),
                        prefixIcon: Icons.pin_outlined,
                        keyboardType: TextInputType.number,
                      ),
                    ];
                    if (constraints.maxWidth < 640) {
                      return Column(
                        children: <Widget>[
                          for (int i = 0; i < fields.length; i++) ...<Widget>[
                            if (i != 0) const SizedBox(height: AppSpacing.md),
                            fields[i],
                          ],
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        for (int i = 0; i < fields.length; i++) ...<Widget>[
                          if (i != 0) const SizedBox(width: AppSpacing.md),
                          Expanded(child: fields[i]),
                        ],
                      ],
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                Align(
                  alignment: Alignment.centerRight,
                  child: AppButton(
                    label: l10n.get('common.saveChanges'),
                    icon: Icons.save_outlined,
                    onPressed: _save,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return ResponsiveContainer(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppPageHeader(
            eyebrow: l10n.get('common.profile'),
            title: l10n.get('profile.title'),
            subtitle: l10n.get('profile.subtitle'),
          ),
          const SizedBox(height: AppSpacing.md),
          DemoNotice(message: l10n.get('profile.demoNotice'), dense: true),
          const SizedBox(height: AppSpacing.lg),
          headerCard,
          const SizedBox(height: AppSpacing.lg),
          LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              if (constraints.maxWidth < 960) {
                return Column(
                  children: <Widget>[
                    form,
                    const SizedBox(height: AppSpacing.md),
                    _RolePreviewCard(),
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(flex: 7, child: form),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(flex: 3, child: _RolePreviewCard()),
                ],
              );
            },
          ),
          const SizedBox(height: AppSpacing.xl),
        ],
      ),
    );
  }
}

class _RolePreviewCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ThemeData theme = Theme.of(context);
    return AppSectionCard(
      title: l10n.get('common.roleDashboardsPreview'),
      child: Column(
        children: UserRole.values
            .map(
              (UserRole role) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  radius: 17,
                  backgroundColor: role.accent.withValues(alpha: 0.12),
                  child: Icon(role.icon, size: 17, color: role.accent),
                ),
                title: Text(
                  l10n.get(role.labelKey),
                  style: theme.textTheme.bodyMedium,
                ),
                trailing: Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onTap: () => context.go(role.dashboardPath),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}
