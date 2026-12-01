import '../models/expense_model.dart';
import '../repositories/expense_repository.dart';
import 'database_session_service.dart';

class ExpenseService {
  final ExpenseRepository _expenseRepository =
      ExpenseRepository();

  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  Future<String?> createExpense({
    required String concept,
    required String amount,
    required int? expenseTypeId,
    int? periodicQuantity,
    String? periodicUnit,
  }) async {
    // Validar concepto.
    if (concept.trim().isEmpty) {
      return 'Ingresa el concepto del gasto.';
    }

    // Validar cantidad.
    final parsedAmount = double.tryParse(
      amount.trim().replaceAll(',', '.'),
    );

    if (parsedAmount == null || parsedAmount <= 0) {
      return 'Ingresa una cantidad válida.';
    }

    // Validar categoría.
    if (expenseTypeId == null) {
      return 'Selecciona un tipo de gasto.';
    }

    // Validar periodicidad.
    if ((periodicQuantity == null) !=
        (periodicUnit == null)) {
      return 'Completa la periodicidad.';
    }

    if (periodicQuantity != null &&
        periodicQuantity <= 0) {
      return 'La periodicidad debe ser mayor que cero.';
    }

    // Obtener usuario de la sesión.
    final userId = await _sessionService.getUserId();

    if (userId == null) {
      return 'No hay una sesión activa.';
    }

    // Crear modelo.
    final expense = ExpenseModel(
      concept: concept.trim(),
      amount: parsedAmount,
      date: DateTime.now(),
      expenseTypeId: expenseTypeId,
      userId: userId,
    );

    // Guardar gasto.
    await _expenseRepository.createExpense(
      expense: expense,
      periodicQuantity: periodicQuantity,
      periodicUnit: periodicUnit,
    );

    return null;
  }

  // Consultar gastos del usuario actual.
  Future<List<ExpenseModel>> getExpenses() async {
    final userId = await _sessionService.getUserId();

    if (userId == null) {
      return [];
    }

    return await _expenseRepository.getExpensesByUser(
      userId,
    );
  }
}
