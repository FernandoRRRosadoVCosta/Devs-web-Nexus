import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_styles.dart';

class NexusAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NexusAppBar({super.key, required this.title, this.showBack = false, this.actions});

  final String title;
  final bool showBack;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
              tooltip: 'Voltar',
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.maybePop(context),
            )
          : null,
      title: Text(title, style: AppTextStyles.subtitle.copyWith(color: Colors.white)),
      actions: actions,
    );
  }
}
