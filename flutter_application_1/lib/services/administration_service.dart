import '../models/record_list_item.dart';
import '../models/record_section.dart';
import '../repositories/administration_repository.dart';

class AdministrationService {
  final AdministrationRepository _repository;

  AdministrationService({
    AdministrationRepository? repository,
  }) : _repository = repository ?? AdministrationRepository();

  Future<Map<RecordSection, List<RecordListItem>>> loadAllSections({
    required int userId,
    int limitPerSection = 4,
  }) async {
    final expenses = await _repository.getRecentItemsBySection(
      userId: userId,
      section: RecordSection.expenses,
      limit: limitPerSection,
    );

    final incomes = await _repository.getRecentItemsBySection(
      userId: userId,
      section: RecordSection.incomes,
      limit: limitPerSection,
    );

    final savings = await _repository.getRecentItemsBySection(
      userId: userId,
      section: RecordSection.savings,
      limit: limitPerSection,
    );

    final budgets = await _repository.getRecentItemsBySection(
      userId: userId,
      section: RecordSection.budgets,
      limit: limitPerSection,
    );

    return {
      RecordSection.expenses: expenses,
      RecordSection.incomes: incomes,
      RecordSection.savings: savings,
      RecordSection.budgets: budgets,
    };
  }
}