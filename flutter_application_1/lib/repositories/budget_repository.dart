import '../database/database_helper.dart';
import '../models/budget_model.dart';

class BudgetRepository {
  Future<List<BudgetModel>> getBudgetsByUser(int userId) async {
    final rows = await DatabaseHelper.instance.rawQuery(
      '''
      SELECT *
      FROM presupuestos
      WHERE usuario_id = ?
      ORDER BY id DESC
      ''',
      [userId],
    );

    return rows.map((row) => BudgetModel.fromMap(row)).toList();
  }

  Future<int> insertBudget(BudgetModel budget) async {
    return await DatabaseHelper.instance.insert(
      'presupuestos',
      budget.toMap(),
    );
  }

  Future<int> updateBudget(BudgetModel budget) async {
    if (budget.id == null) {
      throw Exception('El presupuesto no tiene id para actualizar.');
    }

    return await DatabaseHelper.instance.update(
      'presupuestos',
      budget.id!,
      budget.toMap(),
    );
  }

  Future<int> deleteBudget(int id) async {
    return await DatabaseHelper.instance.delete(
      'presupuestos',
      id,
    );
  }
}