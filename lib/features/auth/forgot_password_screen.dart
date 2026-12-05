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

/// Demonstration password reset form.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final AppLocalizations l10n = AppLocalizations.of(context);
    await showPreviewDialog(
      context,
      title: l10n.get('auth.forgot.button'),
      message: l10n.get('auth.forgot.demoNotice'),
      icon: Icons.mark_email_read_outlined,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return AuthShell(
      title: l10n.get('auth.forgot.title'),
      subtitle: l10n.get('auth.forgot.subtitle'),
      form: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppTextField(
              controller: _email,
              label: l10n.get('auth.forgot.email'),
              prefixIcon: Icons.mail_outline_rounded,
              isRequired: true,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              validator: (String? value) => Validators.email(value, l10n),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: l10n.get('auth.forgot.button'),
              icon: Icons.send_rounded,
              expand: true,
              onPressed: _submit,
            ),
            const SizedBox(height: AppSpacing.md),
            DemoNotice(
              message: l10n.get('auth.forgot.demoNotice'),
              dense: true,
            ),
            const SizedBox(height: AppSpacing.sm),
            AppButton(
              label: l10n.get('auth.forgot.back'),
              icon: Icons.arrow_back_rounded,
              variant: AppButtonVariant.text,
              onPressed: () => context.go(AppRoutes.login),
            ),
          ],
        ),
      ),
      footer: const SizedBox.shrink(),
    );
  }
}
