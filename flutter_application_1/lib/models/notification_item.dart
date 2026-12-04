class NotificationItem {
  final int? id;
  final String title;
  final String message;
  final String type;
  final DateTime date;
  final bool isRead;
  final int userId;

  NotificationItem({
    this.id,
    required this.title,
    required this.message,
    required this.type,
    required this.date,
    this.isRead = false,
    required this.userId,
  });

  // Convertir de objeto a mapa para SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': title,
      'mensaje': message,
      'tipo': type,
      'fecha': date.toIso8601String(),
      'leida': isRead ? 1 : 0,
      'usuario_id': userId,
    };
  }

  // Convertir de mapa SQLite a objeto
  factory NotificationItem.fromMap(
    Map<String, dynamic> map,
  ) {
    return NotificationItem(
      id: map['id'] as int?,
      title: map['titulo'] as String,
      message: map['mensaje'] as String,
      type: map['tipo'] as String,
      date: DateTime.parse(map['fecha'] as String),
      isRead: (map['leida'] as int) == 1,
      userId: map['usuario_id'] as int,
    );
  }
}
