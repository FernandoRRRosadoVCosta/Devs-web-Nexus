import 'package:flutter/material.dart';
import 'app_colors.dart';

class NexusNavItem {
  const NexusNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class NexusNavigationBar extends StatelessWidget {
  const NexusNavigationBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
  });

  final List<NexusNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Itens sugeridos para o Nexus.
  static const defaultItems = [
    NexusNavItem(icon: Icons.home_outlined, label: 'Início'),
    NexusNavItem(icon: Icons.newspaper_outlined, label: 'Notícias'),
    NexusNavItem(icon: Icons.school_outlined, label: 'Trilhas'),
    NexusNavItem(icon: Icons.account_tree_outlined, label: 'Organograma'),
    NexusNavItem(icon: Icons.person_outline, label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: AppColors.surface,
      indicatorColor: AppColors.primaryLight,
      destinations: [
        for (final i in items) NavigationDestination(icon: Icon(i.icon), label: i.label),
      ],
    );
  }
}
