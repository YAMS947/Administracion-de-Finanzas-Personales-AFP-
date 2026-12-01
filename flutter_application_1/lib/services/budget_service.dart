import '../models/budget_model.dart';
import '../repositories/budget_repository.dart';

class BudgetService {
  final BudgetRepository _repository;

  BudgetService({
    BudgetRepository? repository,
  }) : _repository = repository ?? BudgetRepository();

  Future<List<BudgetModel>> loadBudgets(int userId) async {
    return await _repository.getBudgetsByUser(userId);
  }

  Future<void> createBudgetFromDuration({
    required int userId,
    required String concepto,
    required String cantidadTexto,
    required DateTime durationDate,
    DateTime? startDate,
    bool activo = true,
  }) async {
    final limpioConcepto = concepto.trim();
    if (limpioConcepto.isEmpty) {
      throw ArgumentError('Ingresa el concepto del presupuesto.');
    }

    final normalizada = cantidadTexto.trim().replaceAll(',', '.');
    final cantidad = double.tryParse(normalizada);
    if (cantidad == null || cantidad <= 0) {
      throw ArgumentError('Ingresa una cantidad válida mayor a cero.');
    }

    final inicio = startDate ?? DateTime.now();
    if (durationDate.isBefore(DateTime(inicio.year, inicio.month, inicio.day))) {
      throw ArgumentError(
        'La fecha de duración no puede ser anterior a la fecha inicial.',
      );
    }

    final budget = BudgetModel(
      concepto: limpioConcepto,
      cantidad: cantidad,
      activo: activo,
      fechaInicio: _formatDate(inicio),
      fechaFin: _formatDate(durationDate),
      usuarioId: userId,
    );

    await _repository.insertBudget(budget);
  }

  Future<void> deleteBudget(int id) async {
    await _repository.deleteBudget(id);
  }

  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }
}