import '../models/statistics_model.dart';
import '../repositories/statistics_repository.dart';
import 'session_service.dart';

class StatisticsService {
  final StatisticsRepository _repository =
  StatisticsRepository();

  final SessionService _sessionService;

  StatisticsService({
    required SessionService sessionService,
  }) : _sessionService = sessionService;

  // Obtener estadísticas del periodo
  Future<StatisticsModel> getStatistics({
    required DateTime? startDate,
    required DateTime? endDate,
  }) async {

    // Validar que se seleccionaron ambas fechas
    if (startDate == null || endDate == null) {
      throw Exception(
        'Selecciona la fecha de inicio y de fin.',
      );
    }

    // Normalizar las fechas
    final start = DateTime(
      startDate.year,
      startDate.month,
      startDate.day,
    );

    final end = DateTime(
      endDate.year,
      endDate.month,
      endDate.day,
    );

    // Validar el intervalo de fechas
    if (start.isAfter(end)) {
      throw Exception(
        'La fecha de inicio no puede ser posterior '
            'a la fecha de fin.',
      );
    }

    // Obtener el usuario activo
    final userId = await _sessionService.getUserId();

    if (userId == null) {
      throw Exception('No hay una sesión activa.');
    }

    // Consultar los ingresos del periodo
    final totalIncome =
    await _repository.getTotalIncome(
      userId: userId,
      startDate: start,
      endDate: end,
    );

    // Consultar los gastos del periodo
    final totalExpenses =
    await _repository.getTotalExpenses(
      userId: userId,
      startDate: start,
      endDate: end,
    );

    // Calcular el balance
    final balance = totalIncome - totalExpenses;

    // Preparar los resultados
    return StatisticsModel(
      totalIncome: totalIncome,
      totalExpenses: totalExpenses,
      balance: balance,
      startDate: start,
      endDate: end,
    );
  }
}