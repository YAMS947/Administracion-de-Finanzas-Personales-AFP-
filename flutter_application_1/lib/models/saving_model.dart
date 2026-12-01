class SavingModel {
  final int? id;

  final String concept;

  final double goal;

  final double currentAmount;

  final double automaticAmount;

  final bool active;

  final int userId;

  const SavingModel({
    this.id,
    required this.concept,
    required this.goal,
    this.currentAmount = 0.0,
    required this.automaticAmount,
    this.active = true,
    required this.userId,
  });
}