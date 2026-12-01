import '../models/saving_model.dart';
import '../repositories/saving_repository.dart';
import 'session_service.dart';

class SavingService {
  final SavingRepository _repository =
  SavingRepository();

  final SessionService _sessionService;

  SavingService({
    required SessionService sessionService,
  }) : _sessionService = sessionService;

  // Registrar un nuevo ahorro
  Future<int> registerSaving({
    required String concept,
    required String objective,
    required String automatic,
    required int? periodicQuantity,
    required String? periodicUnit,
  }) async {

    // Validar campos
    if (concept.trim().isEmpty ||
        objective.trim().isEmpty ||
        automatic.trim().isEmpty ||
        periodicQuantity == null ||
        periodicUnit == null) {
      throw Exception('Completa todos los campos.');
    }

    final goal = double.tryParse(objective.trim());

    final automaticAmount =
    double.tryParse(automatic.trim());

    // Validar cantidades
    if (goal == null ||
        automaticAmount == null ||
        !goal.isFinite ||
        !automaticAmount.isFinite ||
        goal <= 0 ||
        automaticAmount <= 0) {
      throw Exception(
        'Ingresa cantidades numéricas válidas.',
      );
    }

    // Validar periodicidad
    if (periodicQuantity <= 0) {
      throw Exception(
        'La periodicidad debe ser mayor a cero.',
      );
    }

    // Obtener usuario activo
    final userId = await _sessionService.getUserId();

    if (userId == null) {
      throw Exception('No hay una sesión activa.');
    }

    // Calcular la siguiente fecha
    final nextDate = _calculateNextDate(
      DateTime.now(),
      periodicQuantity,
      periodicUnit,
    );

    // Crear el modelo del ahorro
    final saving = SavingModel(
      concept: concept.trim(),
      goal: goal,
      automaticAmount: automaticAmount,
      userId: userId,
    );

    // Guardar en SQLite
    return await _repository.createSaving(
      saving: saving,
      periodicQuantity: periodicQuantity,
      periodicUnit: periodicUnit,
      nextDate: nextDate,
    );
  }

  // Calcular fecha del siguiente apartado
  DateTime _calculateNextDate(
      DateTime currentDate,
      int quantity,
      String unit,
      ) {
    switch (unit) {
      case 'Días':
        return currentDate.add(
          Duration(days: quantity),
        );

      case 'Semanas':
        return currentDate.add(
          Duration(days: quantity * 7),
        );

      case 'Quincenas':
        return currentDate.add(
          Duration(days: quantity * 15),
        );

      case 'Meses':
        return _addMonths(currentDate, quantity);

      case 'Años':
        return _addMonths(currentDate, quantity * 12);

      default:
        throw Exception(
          'Unidad de tiempo no válida.',
        );
    }
  }

  // Evitar fechas inválidas al sumar meses
  DateTime _addMonths(DateTime date, int months) {
    final lastDay = DateTime(
      date.year,
      date.month + months + 1,
      0,
    ).day;

    final day = date.day > lastDay
        ? lastDay
        : date.day;

    return DateTime(
      date.year,
      date.month + months,
      day,
      date.hour,
      date.minute,
      date.second,
    );
  }
}