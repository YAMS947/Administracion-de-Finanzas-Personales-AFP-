import '../database/database_helper.dart';
import '../models/record_list_item.dart';
import '../models/record_section.dart';

class PrincipalRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Obtener el total de ingresos del usuario
  Future<double> getTotalIncome(int userId) async {
    final result = await _db.rawQuery(
      '''
      SELECT COALESCE(SUM(cantidad), 0) AS total
      FROM ingresos
      WHERE usuario_id = ?
      ''',
      [userId],
    );

    return (result.first['total'] as num).toDouble();
  }

  // Obtener el total de gastos del usuario
  Future<double> getTotalExpenses(int userId) async {
    final result = await _db.rawQuery(
      '''
      SELECT COALESCE(SUM(cantidad), 0) AS total
      FROM gastos
      WHERE usuario_id = ?
      ''',
      [userId],
    );

    return (result.first['total'] as num).toDouble();
  }

  // Obtener los gastos del día actual
  Future<double> getTodayExpenses(
      int userId,
      DateTime date,
      ) async {
    final result = await _db.rawQuery(
      '''
      SELECT COALESCE(SUM(cantidad), 0) AS total
      FROM gastos
      WHERE usuario_id = ?
      AND DATE(fecha) = ?
      ''',
      [
        userId,
        date.toIso8601String().substring(0, 10),
      ],
    );

    return (result.first['total'] as num).toDouble();
  }

  // Obtener los movimientos recientes
  Future<List<RecordListItem>> getRecentItems(
      int userId,
      ) async {
    final result = await _db.rawQuery(
      '''
      SELECT id, concepto, cantidad, fecha,
             'income' AS section
      FROM ingresos
      WHERE usuario_id = ?

      UNION ALL

      SELECT id, concepto, cantidad, fecha,
             'expense' AS section
      FROM gastos
      WHERE usuario_id = ?

      ORDER BY fecha DESC
      LIMIT 10
      ''',
      [userId, userId],
    );

    return result.map((row) {
      return RecordListItem(
        id: row['id'] as int,
        concept: row['concepto'] as String,
        amount: (row['cantidad'] as num).toDouble(),
        section: row['section'] == 'income'
            ? RecordSection.incomes
            : RecordSection.expenses,
      );
    }).toList();
  }
}