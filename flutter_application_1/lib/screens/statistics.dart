import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import 'principal.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';

import '../widgets/app_input.dart';
import '../widgets/app_date_picker.dart';

import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';

import '../services/dummy_session_service.dart';

class Statistics extends StatefulWidget {
  const Statistics({
    super.key,
  });

  @override
  State<Statistics> createState() =>
      _StatisticsState();
}

class _StatisticsState
    extends State<Statistics> {

  DateTime? startDate;

  DateTime? endDate;

  final TextEditingController
      incomeController =
      TextEditingController();

  final TextEditingController
      expenseController =
      TextEditingController();

  final TextEditingController
      balanceController =
      TextEditingController();

  @override
  void dispose() {

    incomeController.dispose();

    expenseController.dispose();

    balanceController.dispose();

    super.dispose();
  }

  void _handleConfirm() {

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Las estadísticas se implementarán después',
        ),
      ),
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
      backgroundColor:
          AppColors.background,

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

                      Center(
                        child: Text(
                          'Estadísticas',

                          style:
                              AppTextStyles.bold
                                  .copyWith(
                            fontSize: 24,

                            color:
                                AppColors
                                    .titleText,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      AppDatePicker(
                        label:
                            'Fecha de Inicio',

                        onChanged:
                            (date) {

                          setState(() {
                            startDate =
                                date;
                          });
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppDatePicker(
                        label:
                            'Fecha de Fin',

                        onChanged:
                            (date) {

                          setState(() {
                            endDate =
                                date;
                          });
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppInput(
                        label:
                            'Ingresos',

                        controller:
                            incomeController,

                        readOnly: true,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppInput(
                        label:
                            'Gastos',

                        controller:
                            expenseController,

                        readOnly: true,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppInput(
                        label:
                            'Balance',

                        controller:
                            balanceController,

                        readOnly: true,
                      ),

                      const SizedBox(
                        height: 30,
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

              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}