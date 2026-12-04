import '../database/database_helper.dart';
import '../models/income_model.dart';

class IncomeRepository {
  final DatabaseHelper _databaseHelper =
      DatabaseHelper.instance;

  // Registrar ingreso y su periodicidad, si existe.
  Future<int> createIncome({
    required IncomeModel income,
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
            'concepto': income.concept,
            'cantidad': income.amount,
            'cantidad_intervalo': periodicQuantity,
            'unidad_intervalo': periodicUnit,
            'activo': 1,
            'tipo_movimiento': 'ingreso',
            'tipo_id': income.incomeTypeId,
            'usuario_id': income.userId,
          },
        );
      }

      // Registrar el ingreso.
      final incomeId = await transaction.insert(
        'ingresos',
        {
          ...income.toMap(),
          'recurrencia_id': recurrenceId,
        },
      );

      return incomeId;
    });
  }

  // Consultar ingresos de un usuario.
  Future<List<IncomeModel>> getIncomesByUser(
    int userId,
  ) async {
    final result = await _databaseHelper.rawQuery(
      '''
      SELECT *
      FROM ingresos
      WHERE usuario_id = ?
      ORDER BY fecha DESC
      ''',
      [userId],
    );

    return result
        .map((item) => IncomeModel.fromMap(item))
        .toList();
  }
}
