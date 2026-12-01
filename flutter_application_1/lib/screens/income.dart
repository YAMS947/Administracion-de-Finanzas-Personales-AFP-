import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';

import '../widgets/app_input.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/periodic_income_selector.dart';
import '../widgets/type_selector.dart';

import '../services/database_session_service.dart';
import '../services/income_service.dart';

class Income extends StatefulWidget {
  const Income({super.key});

  @override
  State<Income> createState() => _IncomeState();
}

class _IncomeState extends State<Income> {
  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  final IncomeService _incomeService = IncomeService();

  final TextEditingController conceptController =
      TextEditingController();

  final TextEditingController amountController =
      TextEditingController();

  int? userId;

  int? periodicQuantity;
  String? periodicUnit;

  int? selectedTypeId;

  bool isSaving = false;
  bool isLoadingUser = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  // Obtener el usuario de la sesión.
  Future<void> _loadUser() async {
    try {
      final currentUserId =
          await _sessionService.getUserId();

      if (!mounted) return;

      setState(() {
        userId = currentUserId;
        isLoadingUser = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoadingUser = false;
      });

      showMessage('Error al obtener la sesión.');
    }
  }

  @override
  void dispose() {
    conceptController.dispose();
    amountController.dispose();
    super.dispose();
  }

  // Mostrar mensajes.
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Guardar ingreso mediante el servicio.
  Future<void> saveIncome() async {
    if (isSaving) return;

    if (userId == null) {
      showMessage('No hay una sesión activa.');
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final error = await _incomeService.createIncome(
        concept: conceptController.text,
        amount: amountController.text,
        incomeTypeId: selectedTypeId,
        periodicQuantity: periodicQuantity,
        periodicUnit: periodicUnit,
      );

      if (!mounted) return;

      if (error != null) {
        showMessage(error);
        return;
      }

      showMessage('¡Ingreso registrado correctamente!');

      Navigator.pop(context, true);

    } catch (e) {
      if (!mounted) return;

      showMessage('Error al guardar el ingreso: $e');

    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  // Cancelar registro.
  void cancelIncome() {
    if (isSaving) return;

    Navigator.pop(context);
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
              // Encabezado.
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),

              // Formulario.
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,

                    children: [
                      // Título.
                      Center(
                        child: Text(
                          'Registrar Ingreso',
                          style: AppTextStyles.bold.copyWith(
                            fontSize: 24,
                            color: AppColors.titleText,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      if (isLoadingUser)
                        const Center(
                          child: CircularProgressIndicator(),
                        )
                      else if (userId == null)
                        const Center(
                          child: Text(
                            'No hay un usuario con sesión activa.',
                          ),
                        )
                      else ...[
                        // Concepto del ingreso.
                        AppInput(
                          label: 'Concepto del ingreso',
                          controller: conceptController,
                        ),

                        const SizedBox(height: 18),

                        // Cantidad del ingreso.
                        AppInput(
                          label: 'Cantidad del ingreso',
                          controller: amountController,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Ingreso periódico.
                        PeriodicIncomeSelector(
                          label: 'Ingreso periódico',
                          onChanged: (quantity, unit) {
                            setState(() {
                              if (quantity > 0) {
                                periodicQuantity = quantity;
                                periodicUnit = unit;
                              } else {
                                periodicQuantity = null;
                                periodicUnit = null;
                              }
                            });
                          },
                        ),

                        const SizedBox(height: 18),

                        // Tipo de ingreso.
                        TypeSelector(
                          label: 'Tipo de ingreso',
                          userId: userId!,
                          mode: TypeSelectorMode.income,
                          onChanged: (type) {
                            setState(() {
                              selectedTypeId = type.id;
                            });
                          },
                        ),

                        const SizedBox(height: 30),

                        // Botones.
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [
                            PrimaryButton(
                              text: isSaving
                                  ? 'Guardando...'
                                  : 'Confirmar',
                              onPressed: isSaving
                                  ? () {}
                                  : saveIncome,
                            ),

                            SecondaryButton(
                              text: 'Cancelar',
                              onPressed: cancelIncome,
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Pie de página.
              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}
