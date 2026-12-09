import 'package:flutter/material.dart';

import '../design_system/nexus_design_system.dart';

/// Placeholder da tela de cadastro.
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      // showBack exibe o botão voltar
      appBar: NexusAppBar(title: 'Cadastro', showBack: true),
      body: Center(
        child: Text('Tela de cadastro em construção.', style: AppTextStyles.body),
      ),
    );
  }
}
