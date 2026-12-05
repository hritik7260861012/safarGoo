import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

enum AppButtonVariant { primary, secondary, outline, text }

/// The single button component used across SAFARGOO.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.variant = AppButtonVariant.primary,
    this.expand = false,
    this.isLoading = false,
    this.tooltip,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final AppButtonVariant variant;
  final bool expand;
  final bool isLoading;
  final String? tooltip;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final bool disabled = isLoading || onPressed == null;
    final Widget content = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2.2,
              color: variant == AppButtonVariant.primary ||
                      variant == AppButtonVariant.secondary
                  ? Colors.white
                  : Theme.of(context).colorScheme.primary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (icon != null) ...<Widget>[
                Icon(icon, size: 19),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          );

    final Widget button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
          onPressed: disabled ? null : onPressed,
          child: content,
        ),
      AppButtonVariant.secondary => FilledButton(
          onPressed: disabled ? null : onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: AppColors.textDark,
            disabledBackgroundColor: AppColors.accent.withValues(alpha: 0.4),
            disabledForegroundColor: AppColors.textDark.withValues(alpha: 0.6),
          ),
          child: content,
        ),
      AppButtonVariant.outline => OutlinedButton(
          onPressed: disabled ? null : onPressed,
          child: content,
        ),
      AppButtonVariant.text => TextButton(
          onPressed: disabled ? null : onPressed,
          child: content,
        ),
    };

    final Widget sized = expand
        ? SizedBox(width: double.infinity, child: button)
        : button;

    final Widget labelled = Semantics(
      label: semanticLabel,
      button: true,
      enabled: !disabled,
      child: sized,
    );

    if (tooltip == null) return labelled;
    return Tooltip(message: tooltip!, child: labelled);
  }
}

/// A compact icon button with a consistent tooltip and target size.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.isSelected = false,
    this.size = 44,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool isSelected;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, size: size * 0.5),
        style: IconButton.styleFrom(
          minimumSize: Size(size, size),
          backgroundColor: isSelected
              ? scheme.primary.withValues(alpha: 0.12)
              : Colors.transparent,
          foregroundColor: isSelected ? scheme.primary : null,
        ),
      ),
    );
  }
}

/// Small helper used by headers to keep the responsive action row tidy.
class AppActionRow extends StatelessWidget {
  const AppActionRow({super.key, required this.children, this.spacing = 8});

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}
