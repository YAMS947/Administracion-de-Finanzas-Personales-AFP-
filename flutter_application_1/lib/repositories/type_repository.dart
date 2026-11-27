import '../database/database_helper.dart';
import '../models/type_item.dart';
import '../widgets/type_selector.dart';

class TypeRepository {
  Future<List<TypeItem>> getTypes({
    required TypeSelectorMode mode,
    required int userId,
  }) async {
    final table =
        mode == TypeSelectorMode.income
            ? 'tipos_ingreso'
            : 'tipos_gasto';

    final result =
        await DatabaseHelper.instance.rawQuery(
      '''
      SELECT *
      FROM $table
      WHERE usuario_id = ?
      ORDER BY nombre
      ''',
      [userId],
    );

    return result
        .map(
          (e) => TypeItem.fromMap(e),
        )
        .toList();
  }

  Future<void> createType({
    required TypeSelectorMode mode,
    required int userId,
    required String name,
    required String color,
  }) async {
    final table =
        mode == TypeSelectorMode.income
            ? 'tipos_ingreso'
            : 'tipos_gasto';

    await DatabaseHelper.instance.insert(
      table,
      {
        'nombre': name,
        'color': color,
        'usuario_id': userId,
      },
    );
  }
}