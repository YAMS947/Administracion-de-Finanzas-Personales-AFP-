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
import '../services/expense_service.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  final ExpenseService _expenseService =
      ExpenseService();

  final TextEditingController conceptoController =
      TextEditingController();

  final TextEditingController cantidadController =
      TextEditingController();

  int? userId;
  int? selectedTypeId;

  int? periodicQuantity;
  String? periodicUnit;

  bool isLoadingUser = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  // Obtener usuario de la sesión.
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
    conceptoController.dispose();
    cantidadController.dispose();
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

  // Registrar gasto.
  Future<void> saveExpense() async {
    if (isSaving) return;

    if (userId == null) {
      showMessage('No hay una sesión activa.');
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final error = await _expenseService.createExpense(
        concept: conceptoController.text,
        amount: cantidadController.text,
        expenseTypeId: selectedTypeId,
        periodicQuantity: periodicQuantity,
        periodicUnit: periodicUnit,
      );

      if (!mounted) return;

      if (error != null) {
        showMessage(error);
        return;
      }

      showMessage('¡Gasto registrado correctamente!');

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      showMessage('Error al guardar el gasto: $e');
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  // Cancelar registro.
  void cancelExpense() {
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
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          'Registrar Gasto',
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
                        AppInput(
                          label: 'Concepto Del Gasto',
                          controller: conceptoController,
                        ),

                        const SizedBox(height: 20),

                        AppInput(
                          label: 'Cantidad Del Gasto',
                          controller: cantidadController,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 20),

                        PeriodicIncomeSelector(
                          label: 'Gasto Periódico',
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

                        const SizedBox(height: 20),

                        TypeSelector(
                          label: 'Tipo De Gasto',
                          userId: userId!,
                          mode: TypeSelectorMode.expense,
                          onChanged: (type) {
                            setState(() {
                              selectedTypeId = type.id;
                            });
                          },
                        ),

                        const SizedBox(height: 20),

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
                                  : saveExpense,
                            ),

                            SecondaryButton(
                              text: 'Cancelar',
                              onPressed: cancelExpense,
                            ),
                          ],
                        ),
                      ],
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
