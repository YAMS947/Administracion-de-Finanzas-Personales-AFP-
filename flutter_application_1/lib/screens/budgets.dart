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
import '../services/budget_service.dart';
import '../services/dummy_session_service.dart';
import 'principal.dart';

class Budgets extends StatefulWidget {
  final int userId;

  const Budgets({
    super.key,
    this.userId = 1,
  });

  @override
  State<Budgets> createState() => _BudgetsState();
}

class _BudgetsState extends State<Budgets> {
  final BudgetService _budgetService = BudgetService();

  final TextEditingController _conceptController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  DateTime? _durationDate;
  bool _isSaving = false;

  @override
  void dispose() {
    _conceptController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  Future<void> _handleConfirm() async {
    if (_isSaving) return;

    final concept = _conceptController.text.trim();
    final amount = _amountController.text.trim();

    if (concept.isEmpty || amount.isEmpty || _durationDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Completa Concepto, Cantidad y Duración del Presupuesto',
          ),
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await _budgetService.createBudgetFromDuration(
        userId: widget.userId,
        concepto: concept,
        cantidadTexto: amount,
        durationDate: _durationDate!,
      );

      if (!mounted) return;

      _conceptController.clear();
      _amountController.clear();
      setState(() {
        _durationDate = null;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Presupuesto "$concept" registrado'),
        ),
      );
    } on ArgumentError catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.message.toString()),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo registrar el presupuesto'),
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

  void _handleCancel() {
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
                            text: _isSaving ? 'Guardando...' : 'Confirmar',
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