import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_input.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../services/dummy_session_service.dart';
import 'principal.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // true = pestaña Iniciar Sesión | false = pestaña Registrarse
  bool _isLoginTab = true;

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _registerUserController = TextEditingController();
  final TextEditingController _registerPasswordController = TextEditingController();
  final TextEditingController _repeatPasswordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    _registerUserController.dispose();
    _registerPasswordController.dispose();
    _repeatPasswordController.dispose();
    super.dispose();
  }

  void _switchTab(bool toLogin) {
    setState(() {
      _isLoginTab = toLogin;
    });
  }

  void _handleConfirm() {
    if (_isLoginTab) {
      final loginUser = _userController.text.trim();
      final loginPassword = _passwordController.text;

      if (loginUser.isEmpty || loginPassword.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Completa Usuario y Contraseña para iniciar sesión'),
          ),
        );
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sesión iniciada para $loginUser')),
      );
      return;
    }

    final regUser = _registerUserController.text.trim();
    final regPassword = _registerPasswordController.text;
    final repeatPassword = _repeatPasswordController.text;

    if (regUser.isEmpty || regPassword.isEmpty || repeatPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa todos los campos de Registrarse'),
        ),
      );
      return;
    }

    if (regPassword != repeatPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Las contraseñas no coinciden'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Usuario $regUser registrado correctamente')),
    );
  }

  void _handleCancel() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Principal()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: AppDrawer(sessionService: DummySessionService()),
      body: Builder(
        builder: (context) {
          return Column(
            children: [
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Selector para cambiar entre Iniciar Sesión y Registrarse
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _switchTab(true),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _isLoginTab
                                    ? AppColors.addColor
                                    : AppColors.secondaryContainer,
                                foregroundColor: _isLoginTab
                                    ? AppColors.principalContainer
                                    : AppColors.titleText,
                              ),
                              child: const Text('Iniciar Sesión'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _switchTab(false),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: !_isLoginTab
                                    ? AppColors.addColor
                                    : AppColors.secondaryContainer,
                                foregroundColor: !_isLoginTab
                                    ? AppColors.principalContainer
                                    : AppColors.titleText,
                              ),
                              child: const Text('Registrarse'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      if (_isLoginTab) ...[
                        Center(
                          child: Text(
                            'Iniciar Sesión',
                            style: AppTextStyles.bold.copyWith(
                              fontSize: 24,
                              color: AppColors.titleText,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        AppInput(
                          label: 'Usuario',
                          controller: _userController,
                        ),
                        const SizedBox(height: 14),
                        AppInput(
                          label: 'Contraseña',
                          controller: _passwordController,
                        ),
                      ] else ...[
                        Center(
                          child: Text(
                            'Registrarse',
                            style: AppTextStyles.bold.copyWith(
                              fontSize: 20,
                              color: AppColors.titleText,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppInput(
                          label: 'Usuario',
                          controller: _registerUserController,
                        ),
                        const SizedBox(height: 14),
                        AppInput(
                          label: 'Contraseña',
                          controller: _registerPasswordController,
                        ),
                        const SizedBox(height: 14),
                        AppInput(
                          label: 'Repetir Contraseña',
                          controller: _repeatPasswordController,
                        ),
                      ],

                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PrimaryButton(
                            text: 'Confirmar',
                            onPressed: _handleConfirm,
                          ),
                          const SizedBox(width: 16),
                          SecondaryButton(
                            text: 'Cancelar',
                            onPressed: _handleCancel,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}