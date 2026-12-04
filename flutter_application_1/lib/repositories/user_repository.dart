import '../database/database_helper.dart';
import '../models/user_model.dart';

class UserRepository {

  Future<UserModel?> findByUsername(
    String username,
  ) async {

    final result =
        await DatabaseHelper.instance.rawQuery(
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

    return _mapUser(result.first);
  }

  Future<UserModel?> findById(
    int id,
  ) async {

    final result =
        await DatabaseHelper.instance.rawQuery(
      '''
      SELECT *
      FROM usuarios
      WHERE id = ?
      LIMIT 1
      ''',
      [id],
    );

    if (result.isEmpty) {
      return null;
    }

    return _mapUser(result.first);
  }

  UserModel _mapUser(
    Map<String, dynamic> data,
  ) {

    return UserModel(
      id: data['id'] as int,
      username: data['usuario'] as String,
      passwordHash: data['password_hash'] as String,
    );
  }

  Future<int> createUser({
    required String username,
    required String passwordHash,
  }) async {

    return await DatabaseHelper.instance.insert(
      'usuarios',
      {
        'usuario': username,
        'password_hash': passwordHash,
      },
    );
  }
}
