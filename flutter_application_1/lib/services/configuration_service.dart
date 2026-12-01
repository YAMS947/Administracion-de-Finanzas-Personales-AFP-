import '../models/configuration_model.dart';
import '../repositories/configuration_repository.dart';

class ConfigurationService {
  final ConfigurationRepository _repository;

  ConfigurationService({
    ConfigurationRepository? repository,
  }) : _repository = repository ?? ConfigurationRepository();

  Future<ConfigurationModel> loadConfiguration(int userId) async {
    final config = await _repository.getConfiguration(userId);
    if (config != null) {
      return config;
    }

    // Valores por defecto si aún no existe fila en configuracion para ese usuario
    return const ConfigurationModel(
      ingresos: true,
      gastos: true,
      ahorros: true,
      presupuestos: true,
    );
  }

  Future<void> saveConfiguration({
    required int userId,
    required bool ingresos,
    required bool gastos,
    required bool ahorros,
    required bool presupuestos,
  }) async {
    await _repository.updateConfiguration(
      userId: userId,
      ingresos: ingresos,
      gastos: gastos,
      ahorros: ahorros,
      presupuestos: presupuestos,
    );
  }
}