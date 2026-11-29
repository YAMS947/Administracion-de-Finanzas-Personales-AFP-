import 'record_section.dart';

class RecordListItem {
  final int id;

  final String concept;

  final double amount;

  final RecordSection section;

  const RecordListItem({
    required this.id,
    required this.concept,
    required this.amount,
    required this.section,
  });
}