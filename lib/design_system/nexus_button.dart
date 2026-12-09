import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_styles.dart';

enum NexusButtonType { primary, secondary, text }

class NexusButton extends StatelessWidget {
  const NexusButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.type = NexusButtonType.primary,
    this.icon,
    this.isLoading = false,
    this.fullWidth = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final NexusButtonType type;
  final IconData? icon;
  final bool isLoading;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final onTap = isLoading ? null : onPressed;
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.pill));
    const size = Size(0, 48);

    final content = isLoading
        ? SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: type == NexusButtonType.primary ? Colors.white : AppColors.primary,
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: AppSpacing.sm)],
              Text(label, style: AppTextStyles.button),
            ],
          );

    final Widget button;
    switch (type) {
      case NexusButtonType.primary:
        button = FilledButton(
          onPressed: onTap,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.primary,
            minimumSize: size,
            shape: shape,
          ),
          child: content,
        );
      case NexusButtonType.secondary:
        button = OutlinedButton(
          onPressed: onTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            minimumSize: size,
            shape: shape,
          ),
          child: content,
        );
      case NexusButtonType.text:
        button = TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(foregroundColor: AppColors.primary, minimumSize: size),
          child: content,
        );
    }

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}
