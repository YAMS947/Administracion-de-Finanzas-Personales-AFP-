import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_input.dart';

import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

import '../services/database_session_service.dart';
import '../services/auth_service.dart';

import 'principal.dart';

class Login extends StatefulWidget {
  const Login({
    super.key,
  });

  @override
  State<Login> createState() =>
      _LoginState();
}

class _LoginState extends State<Login> {

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final hasSession =
        await DatabaseSessionService().hasSession();

    if (!mounted) return;

    if (hasSession) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const Principal(),
        ),
      );
    }
  }

  bool _isLoginTab = true;

  final AuthService
      _authService =
          AuthService();

  final TextEditingController
      _userController =
          TextEditingController();

  final TextEditingController
      _passwordController =
          TextEditingController();

  final TextEditingController
      _registerUserController =
          TextEditingController();

  final TextEditingController
      _registerPasswordController =
          TextEditingController();

  final TextEditingController
      _repeatPasswordController =
          TextEditingController();
  

  @override
  void dispose() {

    _userController.dispose();

    _passwordController.dispose();

    _registerUserController.dispose();

    _registerPasswordController.dispose();

    _repeatPasswordController.dispose();

    super.dispose();
  }

  void _switchTab(
    bool toLogin,
  ) {

    setState(() {
      _isLoginTab =
          toLogin;
    });
  }

  Future<void>
      _handleConfirm() async {

    if (_isLoginTab) {

      final loginUser =
          _userController.text
              .trim();

      final loginPassword =
          _passwordController.text;

      if (loginUser.isEmpty ||
          loginPassword.isEmpty) {

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          const SnackBar(
            content: Text(
              'Completa Usuario y Contraseña para iniciar sesión',
            ),
          ),
        );

        return;
      }

      final error =
          await _authService
              .login(
        username:
            loginUser,

        password:
            loginPassword,
      );

      if (error != null) {

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(
          SnackBar(
            content:
                Text(error),
          ),
        );

        return;
      }

      if (!mounted) {
        return;
      }

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (_) =>
              const Principal(),
        ),
      );

      return;
    }

    final regUser =
        _registerUserController
            .text
            .trim();

    final regPassword =
        _registerPasswordController
            .text;

    final repeatPassword =
        _repeatPasswordController
            .text;

    if (regUser.isEmpty ||
        regPassword.isEmpty ||
        repeatPassword
            .isEmpty) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Completa todos los campos de Registrarse',
          ),
        ),
      );

      return;
    }

    if (regPassword !=
        repeatPassword) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Las contraseñas no coinciden',
          ),
        ),
      );

      return;
    }

    final error =
        await _authService
            .register(
      username:
          regUser,

      password:
          regPassword,
    );

    if (error != null) {

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          content:
              Text(error),
        ),
      );

      return;
    }

    if (!mounted) {
      return;
    }

    Navigator.pushReplacement(
      context,

      MaterialPageRoute(
        builder: (_) =>
            const Principal(),
      ),
    );
  }

  void _handleCancel() {

    Navigator.pushReplacement(
      context,

      MaterialPageRoute(
        builder: (_) =>
            const Principal(),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      drawer: AppDrawer(
        sessionService:
            DatabaseSessionService(),
      ),

      body: Builder(
        builder: (context) {

          return Column(
            children: [

              AppHeader(
                enabled: false,
                onMenuPressed: () {

                  Scaffold.of(
                    context,
                  ).openDrawer();
                },
              ),

              Expanded(
                child:
                    SingleChildScrollView(
                  padding:
                      const EdgeInsets.all(
                    24,
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .stretch,

                    children: [

                      Row(
                        children: [

                          Expanded(
                            child:
                                ElevatedButton(
                              onPressed:
                                  () =>
                                      _switchTab(
                                true,
                              ),

                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    _isLoginTab
                                        ? AppColors.addColor
                                        : AppColors.secondaryContainer,

                                foregroundColor:
                                    _isLoginTab
                                        ? AppColors.principalContainer
                                        : AppColors.titleText,
                              ),

                              child:
                                  const Text(
                                'Iniciar Sesión',
                              ),
                            ),
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(
                            child:
                                ElevatedButton(
                              onPressed:
                                  () =>
                                      _switchTab(
                                false,
                              ),

                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    !_isLoginTab
                                        ? AppColors.addColor
                                        : AppColors.secondaryContainer,

                                foregroundColor:
                                    !_isLoginTab
                                        ? AppColors.principalContainer
                                        : AppColors.titleText,
                              ),

                              child:
                                  const Text(
                                'Registrarse',
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      if (_isLoginTab)
                        ...[
                          Center(
                            child: Text(
                              'Iniciar Sesión',

                              style:
                                  AppTextStyles.bold
                                      .copyWith(
                                fontSize:
                                    24,

                                color:
                                    AppColors.titleText,
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 20,
                          ),

                          AppInput(
                            label:
                                'Usuario',

                            controller:
                                _userController,
                          ),

                          const SizedBox(
                            height: 14,
                          ),

                          AppInput(
                            label:
                                'Contraseña',

                            controller:
                                _passwordController,

                            obscureText: true,
                          ),
                        ]
                      else
                        ...[
                          Center(
                            child: Text(
                              'Registrarse',

                              style:
                                  AppTextStyles.bold
                                      .copyWith(
                                fontSize:
                                    20,

                                color:
                                    AppColors.titleText,
                              ),
                            ),
                          ),

                          const SizedBox(
                            height: 12,
                          ),

                          AppInput(
                            label:
                                'Usuario',

                            controller:
                                _registerUserController,
                          ),

                          const SizedBox(
                            height: 14,
                          ),

                          AppInput(
                            label:
                                'Contraseña',

                            controller:
                                _registerPasswordController,
                            obscureText: true,
                          ),

                          const SizedBox(
                            height: 14,
                          ),

                          AppInput(
                            label:
                                'Repetir Contraseña',

                            controller:
                                _repeatPasswordController,
                            obscureText: true,
                          ),
                        ],

                      const SizedBox(
                        height: 24,
                      ),

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,

                        children: [

                          PrimaryButton(
                            text:
                                'Confirmar',

                            onPressed:
                                _handleConfirm,
                          ),

                          const SizedBox(
                            width: 16,
                          ),

                          SecondaryButton(
                            text:
                                'Cancelar',

                            onPressed:
                                _handleCancel,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const AppFooter(
                enabled: false,
              ),
            ],
          );
        },
      ),
    );
  }
}