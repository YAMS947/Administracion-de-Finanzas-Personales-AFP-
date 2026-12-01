import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_input.dart';
import '../widgets/periodic_income_selector.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

import '../services/database_session_service.dart';
import '../services/session_service.dart';
import '../services/saving_service.dart';
import 'principal.dart';

class Savings extends StatefulWidget {
  final SessionService? sessionService;

  const Savings({
    super.key,
    this.sessionService,
  });

  @override
  State<Savings> createState() => _SavingsState();
}

class _SavingsState extends State<Savings> {

  late final SessionService _sessionService;

  late final SavingService _savingService;

  bool isSaving = false;

  @override
  void initState() {
    super.initState();

    _sessionService =
        widget.sessionService ?? DatabaseSessionService();

    _savingService = SavingService(
      sessionService: _sessionService,
    );
  }

  final TextEditingController conceptController =
  TextEditingController();

  final TextEditingController objectiveController =
  TextEditingController();

  final TextEditingController automaticController =
  TextEditingController();

  int? periodicQuantity;
  String? periodicUnit;

  @override
  void dispose() {
    conceptController.dispose();
    objectiveController.dispose();
    automaticController.dispose();
    super.dispose();
  }

  // CANCELAR
  void _handleCancel() {
    if (isSaving) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Principal(
              sessionService: _sessionService,
            ),
      ),
    );
  }

  // CONFIRMAR
  Future<void> _handleConfirm() async {
    if (isSaving) return;

    setState(() {
      isSaving = true;
    });

    try {
      await _savingService.registerSaving(
        concept: conceptController.text,
        objective: objectiveController.text,
        automatic: automaticController.text,
        periodicQuantity: periodicQuantity,
        periodicUnit: periodicUnit,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Ahorro registrado correctamente.',
          ),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              Principal(
                sessionService: _sessionService,
              ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      drawer: AppDrawer(
        sessionService: _sessionService,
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
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 12,
                    ),

                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Center(
                          child: Text(
                            'Registrar Ahorro',
                            style: AppTextStyles.bold.copyWith(
                              fontSize: 24,
                              color: AppColors.titleText,
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // CONCEPTO
                        AppInput(
                          label: 'Concepto Del Ahorro',
                          controller: conceptController,
                        ),

                        const SizedBox(height: 18),

                        // CANTIDAD OBJETIVO
                        AppInput(
                          label: 'Cantidad Objetivo',
                          controller: objectiveController,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // APARTADO AUTOMÁTICO
                        AppInput(
                          label: 'Apartado Automático',
                          controller: automaticController,
                          keyboardType:
                          const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // CONSTANCIA
                        PeriodicIncomeSelector(
                          label:
                          'Constancia de Apartado Automático',
                          onChanged: (quantity, unit) {
                            periodicQuantity = quantity;
                            periodicUnit = unit;
                          },
                        ),

                        const SizedBox(height: 28),

                        // BOTONES
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          children: [

                            PrimaryButton(
                              text: isSaving ? 'Guardando...' : 'Confirmar',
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
