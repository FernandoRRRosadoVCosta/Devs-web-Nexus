import 'package:flutter/material.dart';

import '../core/navigation/app_destination.dart';
import '../design_system/nexus_design_system.dart';

/// Menu lateral: marca, itens montados a partir da lista de destinos e "Sair".
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.destinations,
    required this.selected,
    required this.onSelected,
    required this.onLogout,
  });

  final List<AppDestination> destinations;
  final AppDestination selected;
  final ValueChanged<AppDestination> onSelected;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.primary,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, AppSpacing.lg),
                child: Text('Nexus', style: AppTextStyles.logo),
              ),
              // Itens com scroll, para caber em telas baixas
              Expanded(
                child: ListView(
                  children: [
                    for (final destination in destinations)
                      _SidebarItem(
                        label: destination.label,
                        selected: destination == selected,
                        onTap: () => onSelected(destination),
                      ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onLogout,
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.surface,
                    overlayColor: AppColors.surface,
                    minimumSize: const Size(44, 44),
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  ),
                  child: Text(
                    'Sair',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.surface,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.surface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Um item do menu; o selecionado tem fundo branco e texto azul escuro.
class _SidebarItem extends StatelessWidget {
  const _SidebarItem({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.md);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? AppColors.surface : Colors.transparent,
          borderRadius: radius,
          // Hover e foco visíveis sobre o fundo azul; cursor de clique no site
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            mouseCursor: SystemMouseCursors.click,
            hoverColor: selected ? AppColors.primaryLight : Colors.white.withValues(alpha: 0.12),
            focusColor: selected ? AppColors.primaryLight : Colors.white.withValues(alpha: 0.24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    style: selected
                        ? AppTextStyles.body.copyWith(color: AppColors.primaryDark, fontWeight: FontWeight.w700)
                        : AppTextStyles.body.copyWith(color: AppColors.surface),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
