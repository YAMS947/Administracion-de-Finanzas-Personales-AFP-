import '../database/database_helper.dart';

import '../models/user_model.dart';

class UserRepository {

  Future<UserModel?>
      findByUsername(
    String username,
  ) async {

    final result =
        await DatabaseHelper.instance
            .rawQuery(
      '''
      SELECT *
      FROM usuarios
      WHERE usuario = ?
      LIMIT 1
      ''',
      [username],
    );

    if (result.isEmpty) {
      return null;
    }

    final data =
        result.first;

    return UserModel(
      id: data['id'],
      username:
          data['usuario'],
      passwordHash:
          data['password_hash'],
    );
  }

  Future<int>
      createUser({

    required String username,

    required String passwordHash,

  }) async {

    return await DatabaseHelper
        .instance
        .insert(
      'usuarios',
      {
        'usuario':
            username,

        'password_hash':
            passwordHash,
      },
    );
  }
}