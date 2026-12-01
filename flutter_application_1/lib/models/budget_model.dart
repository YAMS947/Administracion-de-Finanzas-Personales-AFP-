class BudgetModel {
  final int? id;
  final String concepto;
  final double cantidad;
  final bool activo;
  final String fechaInicio;
  final String fechaFin;
  final int usuarioId;

  const BudgetModel({
    this.id,
    required this.concepto,
    required this.cantidad,
    this.activo = true,
    required this.fechaInicio,
    required this.fechaFin,
    required this.usuarioId,
  });

  factory BudgetModel.fromMap(Map<String, dynamic> map) {
    return BudgetModel(
      id: map['id'] as int?,
      concepto: map['concepto'] as String,
      cantidad: (map['cantidad'] as num).toDouble(),
      activo: map['activo'] == 1,
      fechaInicio: map['fecha_inicio'] as String,
      fechaFin: map['fecha_fin'] as String,
      usuarioId: map['usuario_id'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'concepto': concepto,
      'cantidad': cantidad,
      'activo': activo ? 1 : 0,
      'fecha_inicio': fechaInicio,
      'fecha_fin': fechaFin,
      'usuario_id': usuarioId,
    };
  }
}