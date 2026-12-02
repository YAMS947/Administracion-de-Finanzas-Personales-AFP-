import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_checkbox.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

import '../repositories/configuration_repository.dart';
import '../services/database_session_service.dart';
import '../services/dummy_session_service.dart';
import 'login.dart';
import 'principal.dart';

class Configuration extends StatefulWidget {
  final int userId;

  const Configuration({
    super.key,
    this.userId = 1,
  });

  @override
  State<Configuration> createState() => _ConfigurationState();
}

class _ConfigurationState extends State<Configuration> {
  final ConfigurationRepository _configurationRepository =
      ConfigurationRepository();
  final DatabaseSessionService _sessionService = DatabaseSessionService();

  bool ingresos = false;
  bool gastos = false;
  bool ahorros = true;
  bool presupuestos = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadConfiguration();
  }

  Future<void> _loadConfiguration() async {
    try {
      final config =
          await _configurationRepository.getConfiguration(widget.userId);
      if (!mounted) return;
      if (config != null) {
        setState(() {
          ingresos = config.ingresos;
          gastos = config.gastos;
          ahorros = config.ahorros;
          presupuestos = config.presupuestos;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _handleCancel() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Principal(),
      ),
    );
  }

  Future<void> _handleConfirm() async {
    try {
      await _configurationRepository.updateConfiguration(
        userId: widget.userId,
        ingresos: ingresos,
        gastos: gastos,
        ahorros: ahorros,
        presupuestos: presupuestos,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Configuración guardada.'),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo guardar la configuración.'),
        ),
      );
    }
  }

  Future<void> _handleLogout() async {
    try {
      await _sessionService.logout();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const Login(),
        ),
        (route) => false,
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo cerrar la sesión.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: AppDrawer(
        sessionService: DummySessionService(),
      ),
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
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                'Configuración',
                                style: AppTextStyles.bold.copyWith(
                                  fontSize: 24,
                                  color: AppColors.titleText,
                                ),
                              ),
                              const SizedBox(height: 22),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  'Notificaciones',
                                  style: AppTextStyles.medium.copyWith(
                                    fontSize: 16,
                                    color: AppColors.principalText,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              AppCheckbox(
                                label: 'Ingresos',
                                value: ingresos,
                                fontSize: 16,
                                boxSize: 20,
                                spacing: 10,
                                onChanged: (value) {
                                  setState(() {
                                    ingresos = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 4),
                              AppCheckbox(
                                label: 'Gastos',
                                value: gastos,
                                fontSize: 16,
                                boxSize: 20,
                                spacing: 10,
                                onChanged: (value) {
                                  setState(() {
                                    gastos = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 4),
                              AppCheckbox(
                                label: 'Ahorros',
                                value: ahorros,
                                fontSize: 16,
                                boxSize: 20,
                                spacing: 10,
                                onChanged: (value) {
                                  setState(() {
                                    ahorros = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 4),
                              AppCheckbox(
                                label: 'Presupuestos',
                                value: presupuestos,
                                fontSize: 16,
                                boxSize: 20,
                                spacing: 10,
                                onChanged: (value) {
                                  setState(() {
                                    presupuestos = value;
                                  });
                                },
                              ),
                              const SizedBox(height: 14),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: ElevatedButton(
                                  onPressed: _handleLogout,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        AppColors.principalContainer,
                                    foregroundColor: const Color(0xFF424242),
                                    elevation: 5,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      side: const BorderSide(
                                        color: Color(0xFF9E9E9E),
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Cerrar Sesión',
                                    style: AppTextStyles.bold.copyWith(
                                      fontSize: 14,
                                      color: const Color(0xFF424242),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 170),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  PrimaryButton(
                                    text: 'Confirmar',
                                    onPressed: _handleConfirm,
                                  ),
                                  const SizedBox(width: 12),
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
              ),
              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}