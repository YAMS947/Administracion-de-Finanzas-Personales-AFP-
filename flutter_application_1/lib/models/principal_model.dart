import 'record_list_item.dart';

class PrincipalModel {
  final String username;

  final double balance;

  final double todayExpenses;

  final List<RecordListItem> recentItems;

  const PrincipalModel({
    required this.username,
    required this.balance,
    required this.todayExpenses,
    required this.recentItems,
  });
}