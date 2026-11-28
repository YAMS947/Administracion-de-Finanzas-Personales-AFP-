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

import '../services/dummy_session_service.dart';
import '../database/database_helper.dart';

class Income extends StatefulWidget {
  const Income({super.key});

  @override
  State<Income> createState() => _IncomeState();
}

class _IncomeState extends State<Income> {

  // Usuario de prueba
  final int userId = 1;

  // Controladores de los campos
  final TextEditingController conceptController =
      TextEditingController();

  final TextEditingController amountController =
      TextEditingController();

  // Datos de periodicidad
  int? periodicQuantity;
  String? periodicUnit;

  // Tipo de ingreso seleccionado
  int? selectedTypeId;

  bool isSaving = false;

  @override
  void dispose() {
    conceptController.dispose();
    amountController.dispose();
    super.dispose();
  }

  // Mostrar mensajes
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  // Guardar ingreso
  Future<void> saveIncome() async {

    // Validar campos vacíos
    if (conceptController.text.trim().isEmpty ||
        amountController.text.trim().isEmpty ||
        selectedTypeId == null) {

      showMessage(
        'Completa todos los campos y selecciona un tipo de ingreso.',
      );

      return;
    }

    // Validar cantidad
    final amount = double.tryParse(
      amountController.text.trim().replaceAll(',', '.'),
    );

    if (amount == null || amount <= 0) {
      showMessage('Ingresa una cantidad válida.');
      return;
    }

    if (isSaving) return;

    setState(() {
      isSaving = true;
    });

    try {

      final db = DatabaseHelper.instance;

      int? recurrenceId;

      // Guardar periodicidad cuando exista
      if (periodicQuantity != null &&
          periodicUnit != null) {

        recurrenceId = await db.insert(
          'recurrencias',
          {
            'concepto': conceptController.text.trim(),
            'cantidad': amount,
            'cantidad_intervalo': periodicQuantity,
            'unidad_intervalo': periodicUnit,
            'activo': 1,
            'tipo_movimiento': 'ingreso',
            'tipo_id': selectedTypeId,
            'usuario_id': userId,
          },
        );
      }

      // Guardar ingreso
      await db.insert(
        'ingresos',
        {
          'concepto': conceptController.text.trim(),
          'cantidad': amount,
          'fecha': DateTime.now().toIso8601String(),
          'tipo_ingreso_id': selectedTypeId,
          'recurrencia_id': recurrenceId,
          'usuario_id': userId,
        },
      );

      if (!mounted) return;

      showMessage('¡Ingreso registrado correctamente!');

      Navigator.pop(context);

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

  // Cancelar registro
  void cancelIncome() {
    if (isSaving) return;
    Navigator.pop(context);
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

              // Encabezado
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),

              // Formulario
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      // Título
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

                      // Concepto del ingreso
                      AppInput(
                        label: 'Concepto del ingreso',
                        controller: conceptController,
                      ),

                      const SizedBox(height: 18),

                      // Cantidad del ingreso
                      AppInput(
                        label: 'Cantidad del ingreso',
                        controller: amountController,
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Ingreso periódico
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

                      // Tipo de ingreso
                      TypeSelector(
                        label: 'Tipo de ingreso',
                        userId: userId,
                        mode: TypeSelectorMode.income,

                        onChanged: (type) {
                          setState(() {
                            selectedTypeId = type.id;
                          });
                        },
                      ),

                      const SizedBox(height: 30),

                      // Botones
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
                  ),
                ),
              ),

              // Pie de página
              const AppFooter(),

            ],
          );
        },
      ),
    );
  }
}
