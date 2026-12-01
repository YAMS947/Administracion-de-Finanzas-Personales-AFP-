import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_checkbox.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

import '../services/configuration_service.dart';
import '../services/dummy_session_service.dart';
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
  final ConfigurationService _configurationService = ConfigurationService();

  // NOTIFICACIONES
  bool ingresos = false;
  bool gastos = false;
  bool ahorros = false;
  bool presupuestos = false;
  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    try {
      final config = await _configurationService.loadConfiguration(widget.userId);
      if (!mounted) return;
      setState(() {
        ingresos = config.ingresos;
        gastos = config.gastos;
        ahorros = config.ahorros;
        presupuestos = config.presupuestos;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo cargar la configuración.'),
        ),
      );
    }
  }

  // CANCELAR
  void _handleCancel() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Principal(),
      ),
    );
  }

  // CONFIRMAR
  Future<void> _handleConfirm() async {
    if (_isSaving) return;

    setState(() {
      _isSaving = true;
    });

    try {
      await _configurationService.saveConfiguration(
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
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  // CERRAR SESIÓN
  void _handleLogout() {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Aquí conectaremos el cierre de sesión.',
        ),
      ),
    );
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

              // ENCABEZADO
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),

              // CONTENIDO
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
                              // TITULO
                              Text(
                                'Configuración',
                                style: AppTextStyles.bold.copyWith(
                                  fontSize: 24,
                                  color: AppColors.titleText,
                                ),
                              ),

                              const SizedBox(height: 22),

                              // NOTIFICACIONES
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

                              // INGRESOS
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

                              // GASTOS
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

                              // AHORROS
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

                              // PRESUPUESTOS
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

                              // CERRAR SESIÓN
                              Align(
                                alignment: Alignment.centerLeft,
                                child: ElevatedButton(
                                  onPressed: _handleLogout,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        AppColors.principalContainer,
                                    foregroundColor:
                                        const Color(0xFF424242),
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

                              // BOTONES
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

              // PIE DE PÁGINA
              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}
