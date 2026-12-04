class IncomeModel {
  final int? id;
  final String concept;
  final double amount;
  final DateTime date;
  final int incomeTypeId;
  final int? recurrenceId;
  final int userId;

  const IncomeModel({
    this.id,
    required this.concept,
    required this.amount,
    required this.date,
    required this.incomeTypeId,
    this.recurrenceId,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'concepto': concept,
      'cantidad': amount,
      'fecha': date.toIso8601String(),
      'tipo_ingreso_id': incomeTypeId,
      'recurrencia_id': recurrenceId,
      'usuario_id': userId,
    };
  }

  factory IncomeModel.fromMap(Map<String, dynamic> map) {
    return IncomeModel(
      id: map['id'] as int?,
      concept: map['concepto'] as String,
      amount: (map['cantidad'] as num).toDouble(),
      date: DateTime.parse(map['fecha'].toString()),
      incomeTypeId: map['tipo_ingreso_id'] as int,
      recurrenceId: map['recurrencia_id'] as int?,
      userId: map['usuario_id'] as int,
    );
  }
}
