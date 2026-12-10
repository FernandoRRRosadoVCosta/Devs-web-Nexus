import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Bloco com uma data curta (ex.: 12/12) em fundo azul-claro.
class DateBlock extends StatelessWidget {
  const DateBlock({super.key, required this.date});

  final String date;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 72, minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm + AppSpacing.xs),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Text(date, style: AppTextStyles.button.copyWith(color: AppColors.primaryDark)),
    );
  }
}
