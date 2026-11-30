import '../database/database_helper.dart';

class SessionRepository {

  Future<void>
      createSession(
    int userId,
  ) async {

    await DatabaseHelper.instance
        .rawDelete(
      '''
      DELETE FROM sesion
      ''',
    );

    await DatabaseHelper.instance
        .insert(
      'sesion',
      {
        'id': 1,
        'usuario_id':
            userId,
      },
    );
  }

  Future<int?>
      getCurrentUserId() async {

    final result =
        await DatabaseHelper.instance
            .rawQuery(
      '''
      SELECT usuario_id
      FROM sesion
      LIMIT 1
      ''',
    );

    if (result.isEmpty) {
      return null;
    }

    return result.first[
        'usuario_id'] as int;
  }

  Future<void>
      logout() async {

    await DatabaseHelper.instance
        .rawDelete(
      '''
      DELETE FROM sesion
      ''',
    );
  }

  Future<bool>
      hasSession() async {

    final userId =
        await getCurrentUserId();

    return userId != null;
  }
}