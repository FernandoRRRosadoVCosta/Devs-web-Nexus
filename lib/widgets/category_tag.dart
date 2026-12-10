import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Etiqueta pequena em pílula (categoria, "Destaque"...).
class CategoryTag extends StatelessWidget {
  const CategoryTag({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md - AppSpacing.xs, vertical: AppSpacing.xs),
        child: Text(label, style: AppTextStyles.label.copyWith(color: AppColors.primaryDark)),
      ),
    );
  }
}
