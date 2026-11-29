import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_input.dart';
import '../widgets/app_date_picker.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../services/dummy_session_service.dart';
import 'principal.dart';

class Budgets extends StatefulWidget {
  const Budgets({super.key});

  @override
  State<Budgets> createState() => _BudgetsState();
}

class _BudgetsState extends State<Budgets> {
  final TextEditingController _conceptController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  DateTime? _durationDate;

  @override
  void dispose() {
    _conceptController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _handleConfirm() {
    final concept = _conceptController.text.trim();
    final amount = _amountController.text.trim();

    if (concept.isEmpty || amount.isEmpty || _durationDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Completa Concepto, Cantidad y Duración del Presupuesto'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Presupuesto "$concept" registrado'),
      ),
    );
  }

  void _handleCancel() {
    _conceptController.clear();
    _amountController.clear();
    setState(() {
      _durationDate = null;
    });
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Principal()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: AppDrawer(sessionService: DummySessionService()),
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
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          'Registrar Presupuesto',
                          style: AppTextStyles.bold.copyWith(
                            fontSize: 24,
                            color: AppColors.titleText,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppInput(
                        label: 'Concepto Del Presupuesto',
                        controller: _conceptController,
                      ),
                      const SizedBox(height: 16),
                      AppInput(
                        label: 'Cantidad Del Presupuesto',
                        controller: _amountController,
                      ),
                      const SizedBox(height: 16),
                      AppDatePicker(
                        label: 'Duración del Presupuesto',
                        onChanged: (date) {
                          setState(() {
                            _durationDate = date;
                          });
                        },
                      ),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PrimaryButton(
                            text: 'Confirmar',
                            onPressed: _handleConfirm,
                          ),
                          const SizedBox(width: 16),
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
              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}