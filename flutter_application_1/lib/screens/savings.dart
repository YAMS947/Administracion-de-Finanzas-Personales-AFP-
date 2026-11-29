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

import '../services/dummy_session_service.dart';
import 'principal.dart';

class Savings extends StatefulWidget {
  const Savings({super.key});

  @override
  State<Savings> createState() => _SavingsState();
}

class _SavingsState extends State<Savings> {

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
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Principal(),
      ),
    );
  }

  // CONFIRMAR
  void _handleConfirm() {

    if (conceptController.text.trim().isEmpty ||
        objectiveController.text.trim().isEmpty ||
        automaticController.text.trim().isEmpty ||
        periodicQuantity == null ||
        periodicUnit == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Completa todos los campos.',
          ),
        ),
      );

      return;
    }

    final objective =
        double.tryParse(objectiveController.text);

    final automatic =
        double.tryParse(automaticController.text);

    if (objective == null ||
        automatic == null ||
        objective <= 0 ||
        automatic <= 0) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Ingresa cantidades numéricas válidas.',
          ),
        ),
      );

      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Datos del ahorro confirmados.',
        ),
      ),
    );

    // Aquí posteriormente conectaremos
    // el registro con la base de datos.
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
