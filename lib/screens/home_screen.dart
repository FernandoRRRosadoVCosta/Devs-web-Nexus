import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Placeholder da Home, aberta após o login.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: NexusAppBar(title: 'Home'),
      body: Center(
        child: Text('Bem-vindo ao Nexus!', style: AppTextStyles.subtitle),
      ),
    );
  }
}
