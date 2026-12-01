import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/floating_add_button.dart';
import '../widgets/app_input.dart';
import '../widgets/recent_items_section.dart';

import '../services/database_session_service.dart';
import '../services/income_service.dart';
import '../services/expense_service.dart';

import '../models/record_list_item.dart';
import '../models/record_section.dart';

class Principal extends StatefulWidget {
  const Principal({super.key});

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  final IncomeService _incomeService = IncomeService();
  final ExpenseService _expenseService = ExpenseService();

  final TextEditingController dineroController =
      TextEditingController(text: '\$0.00');

  final TextEditingController gastosController =
      TextEditingController(text: '\$0.00');

  String username = 'Usuario';

  List<RecordListItem> recentItems = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      // Obtener ingresos y gastos del usuario.
      final incomes = await _incomeService.getIncomes();
      final expenses = await _expenseService.getExpenses();

      final name = await _sessionService.getUsername();

      // Calcular total de ingresos.
      final double totalIncome = incomes.fold<double>(
        0.0,
        (total, item) => total + item.amount,
      );

      // Calcular total de gastos.
      final double totalExpenses = expenses.fold<double>(
        0.0,
        (total, item) => total + item.amount,
      );

      // Calcular gastos del día.
      final today = DateTime.now();

      final double expensesToday = expenses
          .where((item) =>
              item.date.year == today.year &&
              item.date.month == today.month &&
              item.date.day == today.day)
          .fold<double>(
            0.0,
            (total, item) => total + item.amount,
          );

      // Crear lista de movimientos.
      final List<MapEntry<DateTime, RecordListItem>> movements = [];

      for (final income in incomes) {
        movements.add(
          MapEntry(
            income.date,
            RecordListItem(
              id: income.id ?? 0,
              concept: income.concept,
              amount: income.amount,
              section: RecordSection.incomes,
            ),
          ),
        );
      }

      for (final expense in expenses) {
        movements.add(
          MapEntry(
            expense.date,
            RecordListItem(
              id: expense.id ?? 0,
              concept: expense.concept,
              amount: expense.amount,
              section: RecordSection.expenses,
            ),
          ),
        );
      }

      // Ordenar movimientos del más reciente al más antiguo.
      movements.sort(
        (a, b) => b.key.compareTo(a.key),
      );

      if (!mounted) return;

      setState(() {
        username = name ?? 'Usuario';

        dineroController.text =
            '\$${(totalIncome - totalExpenses).toStringAsFixed(2)}';

        gastosController.text =
            '\$${expensesToday.toStringAsFixed(2)}';

        recentItems = movements
            .take(4)
            .map((movement) => movement.value)
            .toList();

        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al cargar los movimientos: $e'),
        ),
      );
    }
  }

  @override
  void dispose() {
    dineroController.dispose();
    gastosController.dispose();
    super.dispose();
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
          return Stack(
            children: [
              Column(
                children: [
                  AppHeader(
                    onMenuPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        children: [
                          Center(
                            child: Text(
                              '¡Hola De Nuevo $username!',
                              style: AppTextStyles.bold.copyWith(
                                fontSize: 24,
                                color: AppColors.titleText,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          AppInput(
                            label: 'Dinero Actual',
                            controller: dineroController,
                            readOnly: true,
                          ),

                          const SizedBox(height: 20),

                          AppInput(
                            label: 'Gastos De Hoy',
                            controller: gastosController,
                            readOnly: true,
                          ),

                          const SizedBox(height: 20),

                          if (_isLoading)
                            const CircularProgressIndicator()
                          else
                            RecentItemsSection(
                              title: 'Movimientos Recientes',
                              items: recentItems,
                            ),
                        ],
                      ),
                    ),
                  ),

                  const AppFooter(),
                ],
              ),

              Positioned(
                bottom: 85,
                right: 15,
                child: FloatingAddButton(),
              ),
            ],
          );
        },
      ),
    );
  }
}
