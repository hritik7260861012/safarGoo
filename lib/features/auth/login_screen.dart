import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/constants/app_routes.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/app_button.dart';
import '../../core/widgets/app_dialog.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/demo_notice.dart';
import 'widgets/auth_shell.dart';

/// Demonstration sign-in form. No credentials are verified or stored.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _identifier = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _obscure = true;
  bool _remember = true;

  @override
  void dispose() {
    _identifier.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    await showPreviewDialog(
      context,
      title: l10n.get('auth.login.button'),
      message: l10n.get('auth.login.demoNotice'),
      icon: Icons.lock_outline_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return AuthShell(
      title: l10n.get('auth.login.title'),
      subtitle: l10n.get('auth.login.subtitle'),
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppTextField(
              controller: _identifier,
              label: l10n.get('auth.login.identifier'),
              hint: l10n.get('auth.login.identifierHint'),
              prefixIcon: Icons.person_outline_rounded,
              textInputAction: TextInputAction.next,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('auth.login.validation.identifier'),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            AppTextField(
              controller: _password,
              label: l10n.get('auth.login.password'),
              prefixIcon: Icons.lock_outline_rounded,
              obscureText: _obscure,
              textInputAction: TextInputAction.done,
              validator: (String? value) => Validators.requiredField(
                value,
                l10n,
                message: l10n.get('auth.login.validation.password'),
              ),
              suffixIcon: IconButton(
                tooltip: _obscure ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final Widget remember = Row(
                  children: <Widget>[
                    Checkbox(
                      value: _remember,
                      onChanged: (bool? value) =>
                          setState(() => _remember = value ?? false),
                    ),
                    Expanded(
                      child: Text(
                        l10n.get('auth.login.remember'),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                );
                final Widget forgot = TextButton(
                  onPressed: () => context.go(AppRoutes.forgotPassword),
                  child: Text(l10n.get('auth.login.forgot')),
                );
                if (constraints.maxWidth < 360) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      remember,
                      Align(
                        alignment: Alignment.centerRight,
                        child: forgot,
                      ),
                    ],
                  );
                }
                return Row(
                  children: <Widget>[
                    Checkbox(
                      value: _remember,
                      onChanged: (bool? value) =>
                          setState(() => _remember = value ?? false),
                    ),
                    Expanded(
                      child: Text(
                        l10n.get('auth.login.remember'),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    forgot,
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.get('auth.login.button'),
              icon: Icons.login_rounded,
              expand: true,
              onPressed: _login,
            ),
            const SizedBox(height: AppSpacing.md),
            DemoNotice(
              message: l10n.get('auth.login.demoNotice'),
              dense: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.get('auth.login.previewDashboard'),
              icon: Icons.dashboard_outlined,
              variant: AppButtonVariant.text,
              onPressed: () => context.go(AppRoutes.customerDashboard),
            ),
          ],
        ),
      ),
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Flexible(
            child: Text(
              l10n.get('auth.login.noAccount'),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          TextButton(
            onPressed: () => context.go(AppRoutes.register),
            child: Text(l10n.get('auth.login.registerLink')),
          ),
        ],
      ),
    );
  }
}
