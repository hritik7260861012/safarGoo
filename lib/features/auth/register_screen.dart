import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_dropdown.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import 'widgets/auth_shell.dart';

/// Demonstration registration form.
///
/// Admin and Master Admin roles are intentionally absent from the role picker.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  final TextEditingController _address = TextEditingController();
  final TextEditingController _city = TextEditingController();
  final TextEditingController _state = TextEditingController();
  final TextEditingController _pincode = TextEditingController();
  String _userType = 'customer';
  final bool _obscure = true;

  @override
  void dispose() {
    _name.dispose();
    _mobile.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    _address.dispose();
    _city.dispose();
    _state.dispose();
    _pincode.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    await showPreviewDialog(
      context,
      title: l10n.get('auth.register.button'),
      message: l10n.get('auth.register.demoNotice'),
      icon: Icons.person_add_alt_1_outlined,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return AuthShell(
      title: l10n.get('auth.register.title'),
      subtitle: l10n.get('auth.register.subtitle'),
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppTextField(
              controller: _name,
              label: l10n.get('auth.register.fullName'),
              prefixIcon: Icons.person_outline_rounded,
              isRequired: true,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.name(value, l10n),
            ),
            const SizedBox(height: AppSpacing.md),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget mobile = AppTextField(
                  controller: _mobile,
                  label: l10n.get('auth.register.mobile'),
                  prefixIcon: Icons.phone_outlined,
                  isRequired: true,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) => Validators.mobile(value, l10n),
                );
                final Widget email = AppTextField(
                  controller: _email,
                  label: l10n.get('auth.register.email'),
                  prefixIcon: Icons.mail_outline_rounded,
                  isRequired: true,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) => Validators.email(value, l10n),
                );
                if (constraints.maxWidth < 560) {
                  return Column(
                    children: <Widget>[
                      mobile,
                      const SizedBox(height: AppSpacing.md),
                      email,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: mobile),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: email),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget password = AppTextField(
                  controller: _password,
                  label: l10n.get('auth.register.password'),
                  prefixIcon: Icons.lock_outline_rounded,
                  isRequired: true,
                  obscureText: _obscure,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) =>
                      Validators.password(value, l10n),
                );
                final Widget confirm = AppTextField(
                  controller: _confirm,
                  label: l10n.get('auth.register.confirm'),
                  prefixIcon: Icons.lock_reset_rounded,
                  isRequired: true,
                  obscureText: _obscure,
                  textInputAction: TextInputAction.next,
                  validator: (String? value) =>
                      Validators.confirmPassword(value, _password.text, l10n),
                );
                if (constraints.maxWidth < 560) {
                  return Column(
                    children: <Widget>[
                      password,
                      const SizedBox(height: AppSpacing.md),
                      confirm,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: password),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: confirm),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            AppDropdownField<String>(
              label: l10n.get('auth.register.userType'),
              prefixIcon: Icons.badge_outlined,
              initialValue: _userType,
              options: <AppDropdownOption<String>>[
                AppDropdownOption<String>(
                  value: 'customer',
                  label: l10n.get('auth.register.customer'),
                ),
                AppDropdownOption<String>(
                  value: 'owner',
                  label: l10n.get('auth.register.carOwner'),
                ),
                AppDropdownOption<String>(
                  value: 'partner',
                  label: l10n.get('auth.register.partner'),
                ),
              ],
              onChanged: (String? value) =>
                  setState(() => _userType = value ?? 'customer'),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _address,
              label: l10n.get('auth.register.address'),
              prefixIcon: Icons.home_outlined,
              maxLines: 2,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: AppSpacing.md),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget city = AppTextField(
                  controller: _city,
                  label: l10n.get('auth.register.city'),
                  prefixIcon: Icons.location_city_outlined,
                  textInputAction: TextInputAction.next,
                );
                final Widget state = AppTextField(
                  controller: _state,
                  label: l10n.get('auth.register.state'),
                  prefixIcon: Icons.map_outlined,
                  textInputAction: TextInputAction.next,
                );
                final Widget pin = AppTextField(
                  controller: _pincode,
                  label: l10n.get('auth.register.pincode'),
                  prefixIcon: Icons.pin_outlined,
                  keyboardType: TextInputType.number,
                  validator: (String? value) =>
                      value == null || value.trim().isEmpty
                          ? null
                          : Validators.pincode(value, l10n),
                );
                if (constraints.maxWidth < 560) {
                  return Column(
                    children: <Widget>[
                      city,
                      const SizedBox(height: AppSpacing.md),
                      state,
                      const SizedBox(height: AppSpacing.md),
                      pin,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(child: city),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: state),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(child: pin),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.md),
            DemoNotice(
              message: l10n.get('auth.register.adminNotice'),
              dense: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            DemoNotice(
              message: l10n.get('auth.register.demoNotice'),
              dense: true,
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton(
              label: l10n.get('auth.register.button'),
              icon: Icons.person_add_alt_1_outlined,
              expand: true,
              onPressed: _register,
            ),
          ],
        ),
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Flexible(
            child: Text(
              l10n.get('auth.register.haveAccount'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          TextButton(
            onPressed: () => context.go(AppRoutes.login),
            child: Text(l10n.get('auth.register.loginLink')),
          ),
        ],
      ),
    );
  }
}
