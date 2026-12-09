import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../design_system/nexus_design_system.dart';
import 'widgets/auth_layout.dart';
import 'widgets/forgot_password_illustration.dart';

/// Tela de recuperação de senha: pede o e-mail e "envia" um link (mockado).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  // Valida o e-mail: obrigatório e com "@"
  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty || !email.contains('@')) return 'Informe um e-mail válido';
    return null;
  }

  // Envia o link de recuperação (mockado, sem servidor)
  Future<void> _submit() async {
    if (_isLoading) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    // Não continua se a tela já foi removida
    if (!mounted) return;
    await NexusDialog.info(
      context,
      title: 'Link enviado',
      message: 'Enviamos as instruções para o e-mail informado. Confira sua caixa de entrada.',
    );

    // Ao fechar o diálogo, volta para o login
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Mesmo layout de duas colunas do login
    return AuthLayout(
      illustration: const ForgotPasswordIllustration(),
      form: _buildForm(),
    );
  }

  // Formulário de recuperação
  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Recuperar senha', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.sm),
          const Text(
            'Informe seu e-mail e enviaremos um link para criar uma nova senha.',
            style: AppTextStyles.body,
          ),
          const SizedBox(height: AppSpacing.lg),
          // Enter no campo de e-mail envia o formulário
          CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.enter): _submit,
              const SingleActivator(LogicalKeyboardKey.numpadEnter): _submit,
            },
            child: NexusTextFormField(
              label: 'E-mail',
              hint: 'Digite seu e-mail corporativo',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              validator: _validateEmail,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          NexusButton(label: 'Enviar link', isLoading: _isLoading, onPressed: _submit),
          const SizedBox(height: AppSpacing.md),
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primary,
              padding: EdgeInsets.zero,
              alignment: Alignment.centerLeft,
            ),
            child: Text(
              'Voltar para o login',
              style: AppTextStyles.body.copyWith(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
