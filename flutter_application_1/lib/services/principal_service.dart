import '../models/principal_model.dart';
import '../repositories/principal_repository.dart';
import 'session_service.dart';

class PrincipalService {
  final PrincipalRepository _repository =
  PrincipalRepository();

  final SessionService _sessionService;

  PrincipalService({
    required SessionService sessionService,
  }) : _sessionService = sessionService;

  Future<PrincipalModel> getPrincipalData() async {
    // Obtener el usuario activo
    final userId = await _sessionService.getUserId();

    final username = await _sessionService.getUsername();

    // Validar que exista una sesión
    if (userId == null) {
      throw Exception('No hay una sesión activa');
    }

    // Obtener ingresos totales
    final totalIncome =
    await _repository.getTotalIncome(userId);

    // Obtener gastos totales
    final totalExpenses =
    await _repository.getTotalExpenses(userId);

    // Calcular el dinero actual
    final balance = totalIncome - totalExpenses;

    // Obtener los gastos de hoy
    final todayExpenses =
    await _repository.getTodayExpenses(
      userId,
      DateTime.now(),
    );

    // Obtener los movimientos recientes
    final recentItems =
    await _repository.getRecentItems(userId);

    // Preparar los datos para la pantalla
    return PrincipalModel(
      username: username ?? 'Usuario',
      balance: balance,
      todayExpenses: todayExpenses,
      recentItems: recentItems,
    );
  }
}