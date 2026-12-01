class StatisticsModel {
  final double totalIncome;

  final double totalExpenses;

  final double balance;

  final DateTime startDate;

  final DateTime endDate;

  const StatisticsModel({
    required this.totalIncome,
    required this.totalExpenses,
    required this.balance,
    required this.startDate,
    required this.endDate,
  });
}