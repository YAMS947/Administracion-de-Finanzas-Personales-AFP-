class ExpenseModel {
  final int? id;
  final String concept;
  final double amount;
  final DateTime date;
  final int expenseTypeId;
  final int? recurrenceId;
  final int userId;

  const ExpenseModel({
    this.id,
    required this.concept,
    required this.amount,
    required this.date,
    required this.expenseTypeId,
    this.recurrenceId,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'concepto': concept,
      'cantidad': amount,
      'fecha': date.toIso8601String(),
      'tipo_gasto_id': expenseTypeId,
      'recurrencia_id': recurrenceId,
      'usuario_id': userId,
    };
  }

  factory ExpenseModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return ExpenseModel(
      id: map['id'] as int?,
      concept: map['concepto'] as String,
      amount: (map['cantidad'] as num).toDouble(),
      date: DateTime.parse(map['fecha'].toString()),
      expenseTypeId: map['tipo_gasto_id'] as int,
      recurrenceId: map['recurrencia_id'] as int?,
      userId: map['usuario_id'] as int,
    );
  }
}
