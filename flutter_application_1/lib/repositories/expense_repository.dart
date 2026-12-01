import '../database/database_helper.dart';
import '../models/expense_model.dart';

class ExpenseRepository {
  final DatabaseHelper _databaseHelper =
      DatabaseHelper.instance;

  // Registrar gasto y su periodicidad.
  Future<int> createExpense({
    required ExpenseModel expense,
    int? periodicQuantity,
    String? periodicUnit,
  }) async {
    final db = await _databaseHelper.database;

    return await db.transaction((transaction) async {
      int? recurrenceId;

      // Registrar recurrencia cuando corresponda.
      if (periodicQuantity != null &&
          periodicUnit != null) {
        recurrenceId = await transaction.insert(
          'recurrencias',
          {
            'concepto': expense.concept,
            'cantidad': expense.amount,
            'cantidad_intervalo': periodicQuantity,
            'unidad_intervalo': periodicUnit,
            'activo': 1,
            'tipo_movimiento': 'gasto',
            'tipo_id': expense.expenseTypeId,
            'usuario_id': expense.userId,
          },
        );
      }

      // Registrar gasto.
      final expenseId = await transaction.insert(
        'gastos',
        {
          ...expense.toMap(),
          'recurrencia_id': recurrenceId,
        },
      );

      return expenseId;
    });
  }

  // Consultar gastos de un usuario.
  Future<List<ExpenseModel>> getExpensesByUser(
    int userId,
  ) async {
    final result = await _databaseHelper.rawQuery(
      '''
      SELECT *
      FROM gastos
      WHERE usuario_id = ?
      ORDER BY fecha DESC
      ''',
      [userId],
    );

    return result
        .map((item) => ExpenseModel.fromMap(item))
        .toList();
  }
}
