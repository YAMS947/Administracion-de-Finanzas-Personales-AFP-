import '../database/database_helper.dart';
import '../models/record_list_item.dart';
import '../models/record_section.dart';

class AdministrationRepository {
  Future<List<RecordListItem>> getRecentItemsBySection({
    required int userId,
    required RecordSection section,
    int limit = 4,
  }) async {
    late final String sql;

    switch (section) {
      case RecordSection.expenses:
        sql = '''
          SELECT id, concepto, cantidad
          FROM gastos
          WHERE usuario_id = ?
          ORDER BY id DESC
          LIMIT ?
        ''';
        break;

      case RecordSection.incomes:
        sql = '''
          SELECT id, concepto, cantidad
          FROM ingresos
          WHERE usuario_id = ?
          ORDER BY id DESC
          LIMIT ?
        ''';
        break;

      case RecordSection.savings:
        sql = '''
          SELECT id, concepto, cantidad_actual AS cantidad
          FROM ahorros
          WHERE usuario_id = ?
          ORDER BY id DESC
          LIMIT ?
        ''';
        break;

      case RecordSection.budgets:
        sql = '''
          SELECT id, concepto, cantidad
          FROM presupuestos
          WHERE usuario_id = ?
          ORDER BY id DESC
          LIMIT ?
        ''';
        break;
    }

    final rows = await DatabaseHelper.instance.rawQuery(
      sql,
      [userId, limit],
    );

    return rows.map((row) {
      return RecordListItem(
        id: row['id'] as int,
        concept: row['concepto'] as String,
        amount: (row['cantidad'] as num).toDouble(),
        section: section,
      );
    }).toList();
  }
}