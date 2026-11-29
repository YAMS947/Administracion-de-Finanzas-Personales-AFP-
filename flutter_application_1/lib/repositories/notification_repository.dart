import '../database/database_helper.dart';
import '../models/notification_item.dart';

class NotificationRepository {
  final DatabaseHelper dbHelper = DatabaseHelper.instance;

  // GUARDAR NOTIFICACION
  Future<int> createNotification(
    NotificationItem notification,
  ) async {
    return await dbHelper.insert(
      'notificaciones',
      notification.toMap(),
    );
  }

  // CONSULTAR NOTIFICACIONES DE UN USUARIO
  Future<List<NotificationItem>> getNotifications(
    int userId,
  ) async {
    final result = await dbHelper.rawQuery(
      '''
      SELECT * FROM notificaciones
      WHERE usuario_id = ?
      ORDER BY fecha DESC
      ''',
      [userId],
    );

    return result
        .map((item) => NotificationItem.fromMap(item))
        .toList();
  }

  // MARCAR NOTIFICACION COMO LEIDA
  Future<void> markAsRead(
    int notificationId,
  ) async {
    await dbHelper.update(
      'notificaciones',
      notificationId,
      {'leida': 1},
    );
  }

  // MARCAR TODAS COMO LEIDAS
  Future<void> markAllAsRead(
    int userId,
  ) async {
    await dbHelper.rawUpdate(
      '''
      UPDATE notificaciones
      SET leida = 1
      WHERE usuario_id = ?
      ''',
      [userId],
    );
  }

  // ELIMINAR NOTIFICACION
  Future<void> deleteNotification(
    int notificationId,
  ) async {
    await dbHelper.delete(
      'notificaciones',
      notificationId,
    );
  }
}
