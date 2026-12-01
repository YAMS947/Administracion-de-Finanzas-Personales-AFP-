import '../database/database_helper.dart';
import '../models/saving_model.dart';

class SavingRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Registrar ahorro y su recurrencia
  Future<int> createSaving({
    required SavingModel saving,
    required int periodicQuantity,
    required String periodicUnit,
    required DateTime nextDate,
  }) async {
    final db = await _db.database;

    return await db.transaction((txn) async {

      // Registrar el ahorro
      final savingId = await txn.insert(
        'ahorros',
        {
          'concepto': saving.concept,
          'meta': saving.goal,
          'cantidad_actual': saving.currentAmount,
          'apartado_automatico': saving.automaticAmount,
          'activo': saving.active ? 1 : 0,
          'usuario_id': saving.userId,
        },
      );

      // Registrar la recurrencia del ahorro
      await txn.insert(
        'ahorro_recurrente',
        {
          'ahorro_id': savingId,
          'cantidad': saving.automaticAmount,
          'cantidad_intervalo': periodicQuantity,
          'unidad_intervalo': periodicUnit,
          'fecha_siguiente': nextDate.toIso8601String(),
          'activo': 1,
        },
      );

      return savingId;
    });
  }
}