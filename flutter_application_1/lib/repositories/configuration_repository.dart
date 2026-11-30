import '../database/database_helper.dart';
import '../models/configuration_model.dart';

class ConfigurationRepository {

  Future<void>
      createDefaultConfiguration(
    int userId,
  ) async {

    await DatabaseHelper.instance
        .insert(
      'configuracion',
      {

        'usuario_id':
            userId,

        'notificar_ingresos':
            1,

        'notificar_gastos':
            1,

        'notificar_ahorros':
            1,

        'notificar_presupuestos':
            1,
      },
    );
  }

  Future<ConfigurationModel?>
      getConfiguration(
    int userId,
  ) async {

    final result =
        await DatabaseHelper
            .instance
            .rawQuery(
      '''
      SELECT *
      FROM configuracion
      WHERE usuario_id = ?
      LIMIT 1
      ''',
      [userId],
    );

    if (result.isEmpty) {
      return null;
    }

    final data =
        result.first;

    return ConfigurationModel(
      ingresos:
          data['notificar_ingresos'] == 1,

      gastos:
          data['notificar_gastos'] == 1,

      ahorros:
          data['notificar_ahorros'] == 1,

      presupuestos:
          data['notificar_presupuestos'] == 1,
    );
  }

  Future<void>
      updateConfiguration({

    required int userId,

    required bool ingresos,

    required bool gastos,

    required bool ahorros,

    required bool presupuestos,

  }) async {

    final configuration =
        await DatabaseHelper
            .instance
            .rawQuery(
      '''
      SELECT id
      FROM configuracion
      WHERE usuario_id = ?
      LIMIT 1
      ''',
      [userId],
    );

    if (configuration.isEmpty) {

      throw Exception(
        'No existe configuración para el usuario.',
      );
    }

    final configurationId =
        configuration.first['id']
            as int;

    await DatabaseHelper
        .instance
        .update(
      'configuracion',

      configurationId,

      {
        'notificar_ingresos':
            ingresos ? 1 : 0,

        'notificar_gastos':
            gastos ? 1 : 0,

        'notificar_ahorros':
            ahorros ? 1 : 0,

        'notificar_presupuestos':
            presupuestos ? 1 : 0,
      },
    );
  }
}