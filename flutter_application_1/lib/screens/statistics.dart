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

import '../services/database_session_service.dart';
import '../services/session_service.dart';
import '../services/statistics_service.dart';

class Statistics extends StatefulWidget {
  final SessionService? sessionService;

  const Statistics({
    super.key,
    this.sessionService,
  });

  @override
  State<Statistics> createState() =>
      _StatisticsState();
}

class _StatisticsState
    extends State<Statistics> {

  late final SessionService _sessionService;

  late final StatisticsService _statisticsService;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    _sessionService =
        widget.sessionService ?? DatabaseSessionService();

    _statisticsService = StatisticsService(
      sessionService: _sessionService,
    );
  }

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

  Future<void> _handleConfirm() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;

      incomeController.clear();
      expenseController.clear();
      balanceController.clear();
    });

    try {
      final data =
      await _statisticsService.getStatistics(
        startDate: startDate,
        endDate: endDate,
      );

      if (!mounted) return;

      if (startDate?.year != data.startDate.year ||
          startDate?.month != data.startDate.month ||
          startDate?.day != data.startDate.day ||
          endDate?.year != data.endDate.year ||
          endDate?.month != data.endDate.month ||
          endDate?.day != data.endDate.day) {
        return;
      }

      setState(() {
        incomeController.text =
        '\$${data.totalIncome.toStringAsFixed(2)}';

        expenseController.text =
        '\$${data.totalExpenses.toStringAsFixed(2)}';

        balanceController.text =
        '\$${data.balance.toStringAsFixed(2)}';
      });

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
          isLoading = false;
        });
      }
    }
  }

  void _handleCancel() {
    if (isLoading) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Principal(
          sessionService: _sessionService,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      drawer: AppDrawer(
        sessionService: _sessionService,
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

                        onChanged: (date) {
                          setState(() {
                            startDate = date;

                            incomeController.clear();
                            expenseController.clear();
                            balanceController.clear();
                          });
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppDatePicker(
                        label:
                            'Fecha de Fin',

                        onChanged: (date) {
                          setState(() {
                            endDate = date;

                            incomeController.clear();
                            expenseController.clear();
                            balanceController.clear();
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
                            text: isLoading ? 'Consultando...' : 'Confirmar',
                            onPressed: _handleConfirm,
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