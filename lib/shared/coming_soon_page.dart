import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Conteúdo das páginas do menu que ainda não foram construídas.
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const NexusEmptyState(
      icon: Icons.construction_outlined,
      title: 'Tela em construção',
      message: 'Esta página do site ainda está sendo construída.',
    );
  }
}
