import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';

// Nuevos widgets
import '../widgets/app_input.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/periodic_income_selector.dart';
import '../widgets/type_selector.dart';

import '../services/dummy_session_service.dart';

class Expenses extends StatefulWidget {
  const Expenses({
    super.key,
  });

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {

  // Usuario de prueba
  final int userId = 1;

  final TextEditingController conceptoController =
  TextEditingController();

  final TextEditingController cantidadController =
  TextEditingController();

  @override
  void dispose() {
    conceptoController.dispose();
    cantidadController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      drawer: AppDrawer(
        sessionService:
        DummySessionService(),
      ),

      body: Builder(
        builder: (context) {
          return Column(
            children: [

              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context)
                      .openDrawer();
                },
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding:
                  const EdgeInsets.all(24),

                  child: Column(
                    children: [

                      Center(
                        child: Text(
                          'Registrar Gasto',

                          style:
                          AppTextStyles.bold.copyWith(
                            fontSize: 24,

                            color:
                            AppColors.titleText,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      AppInput(
                        label: 'Concepto Del Gasto',
                        controller: conceptoController,
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      AppInput(
                        label: 'Cantidad Del Gasto',
                        controller: cantidadController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),
                      const PeriodicIncomeSelector(
                        label: 'Gasto Periódico',
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      TypeSelector(
                        label: 'Tipo De Gasto',
                        userId: userId,
                        mode: TypeSelectorMode.expense,
                      ),

                      const SizedBox(
                        height: 20,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          PrimaryButton(
                            text: 'Confirmar',
                            onPressed: () {},
                          ),

                          SecondaryButton(
                            text: 'Cancelar',
                            onPressed: () {
                              Navigator.pop(context);
                            },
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