import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../design_system/nexus_design_system.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';
import 'signup_screen.dart';
import 'widgets/auth_layout.dart';
import 'widgets/login_illustration.dart';

/// Tela de login do Nexus: ilustração à esquerda e formulário à direita.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Valida o e-mail: obrigatório e com "@"
  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty || !email.contains('@')) return 'Informe um e-mail válido';
    return null;
  }

  // Valida a senha: obrigatória e com 6 caracteres ou mais
  String? _validatePassword(String? value) {
    if ((value ?? '').length < 6) return 'A senha deve ter 6 caracteres ou mais';
    return null;
  }

  // Envia o formulário (login mockado, sem servidor)
  Future<void> _submit() async {
    if (_isLoading) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));

    // Não navega se a tela já foi removida
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
    );
  }

  // Abre uma tela por cima do login
  void _open(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    // Layout de duas colunas compartilhado com as outras telas de autenticação
    return AuthLayout(
      illustration: const LoginIllustration(),
      form: _buildForm(),
    );
  }

  // Formulário de login (compartilhado entre desktop e mobile)
  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Entrar', style: AppTextStyles.title),
          const SizedBox(height: AppSpacing.sm),
          const Text('Boas-vindas de volta!', style: AppTextStyles.body),
          const SizedBox(height: AppSpacing.lg),
          NexusTextFormField(
            label: 'E-mail',
            hint: 'Digite seu e-mail',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: _validateEmail,
          ),
          const SizedBox(height: AppSpacing.md),
          // Enter no campo de senha envia o formulário
          CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.enter): _submit,
              const SingleActivator(LogicalKeyboardKey.numpadEnter): _submit,
            },
            child: NexusTextFormField(
              label: 'Senha',
              hint: 'Digite sua senha',
              controller: _passwordController,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: _validatePassword,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          NexusButton(label: 'Entrar', isLoading: _isLoading, onPressed: _submit),
          const SizedBox(height: AppSpacing.md),
          _buildLink('Esqueceu a senha?', () => _open(const ForgotPasswordScreen())),
          _buildLink('Não tem conta? Cadastre-se', () => _open(const SignupScreen())),
        ],
      ),
    );
  }

  // Link de texto azul alinhado à esquerda
  Widget _buildLink(String label, VoidCallback onPressed) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: EdgeInsets.zero,
        alignment: Alignment.centerLeft,
      ),
      child: Text(label, style: AppTextStyles.body.copyWith(color: AppColors.primary)),
    );
  }
}
