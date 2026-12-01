import '../models/income_model.dart';
import '../repositories/income_repository.dart';
import 'database_session_service.dart';

class IncomeService {
  final IncomeRepository _incomeRepository =
      IncomeRepository();

  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  Future<String?> createIncome({
    required String concept,
    required String amount,
    required int? incomeTypeId,
    int? periodicQuantity,
    String? periodicUnit,
  }) async {
    // Validar concepto.
    if (concept.trim().isEmpty) {
      return 'Ingresa el concepto del ingreso.';
    }

    // Validar cantidad.
    final parsedAmount = double.tryParse(
      amount.trim().replaceAll(',', '.'),
    );

    if (parsedAmount == null || parsedAmount <= 0) {
      return 'Ingresa una cantidad válida.';
    }

    // Validar categoría.
    if (incomeTypeId == null) {
      return 'Selecciona un tipo de ingreso.';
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
    final income = IncomeModel(
      concept: concept.trim(),
      amount: parsedAmount,
      date: DateTime.now(),
      incomeTypeId: incomeTypeId,
      userId: userId,
    );

    // Guardar ingreso.
    await _incomeRepository.createIncome(
      income: income,
      periodicQuantity: periodicQuantity,
      periodicUnit: periodicUnit,
    );

    return null;
  }

  Future<List<IncomeModel>> getIncomes() async {
    final userId = await _sessionService.getUserId();

    if (userId == null) {
      return [];
    }

    return await _incomeRepository.getIncomesByUser(
      userId,
    );
  }
}
