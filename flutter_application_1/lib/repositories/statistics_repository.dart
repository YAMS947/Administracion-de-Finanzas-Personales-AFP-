import '../database/database_helper.dart';

class StatisticsRepository {
  final DatabaseHelper _db = DatabaseHelper.instance;

  // Obtener ingresos dentro del periodo
  Future<double> getTotalIncome({
    required int userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final result = await _db.rawQuery(
      '''
      SELECT COALESCE(SUM(cantidad), 0) AS total
      FROM ingresos
      WHERE usuario_id = ?
      AND DATE(fecha) BETWEEN ? AND ?
      ''',
      [
        userId,
        _formatDate(startDate),
        _formatDate(endDate),
      ],
    );

    return (result.first['total'] as num).toDouble();
  }

  // Obtener gastos dentro del periodo
  Future<double> getTotalExpenses({
    required int userId,
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final result = await _db.rawQuery(
      '''
      SELECT COALESCE(SUM(cantidad), 0) AS total
      FROM gastos
      WHERE usuario_id = ?
      AND DATE(fecha) BETWEEN ? AND ?
      ''',
      [
        userId,
        _formatDate(startDate),
        _formatDate(endDate),
      ],
    );

    return (result.first['total'] as num).toDouble();
  }

  // Convertir la fecha al formato YYYY-MM-DD
  String _formatDate(DateTime date) {
    return date.toIso8601String().substring(0, 10);
  }
}