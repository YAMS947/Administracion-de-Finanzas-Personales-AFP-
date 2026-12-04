import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../models/record_list_item.dart';
import '../models/record_section.dart';

import 'record_list_popup.dart';

class RecentItemsSection extends StatelessWidget {
  final String title;
  final List<RecordListItem> items;

  const RecentItemsSection({
    super.key,
    required this.title,
    required this.items,
  });

  String _getSectionName(RecordSection section) {
    switch (section) {
      case RecordSection.incomes:
        return 'Ingreso';
      case RecordSection.expenses:
        return 'Gasto';
      case RecordSection.savings:
        return 'Ahorro';
      case RecordSection.budgets:
        return 'Presupuesto';
    }
  }

  Color _getSectionColor(RecordSection section) {
    switch (section) {
      case RecordSection.incomes:
        return Colors.green;
      case RecordSection.expenses:
        return Colors.red;
      case RecordSection.savings:
        return Colors.blue;
      case RecordSection.budgets:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          barrierDismissible: true,
          builder: (_) => RecordListPopup(
            title: title,
            items: items,
          ),
        );
      },

      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: AppColors.secondaryContainer,
          border: Border.all(
            color: AppColors.border1,
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.medium,
            ),

            const SizedBox(height: 12),

            if (items.isEmpty)
              Text(
                'No hay movimientos registrados.',
                style: AppTextStyles.regular,
              )
            else
              ...items.take(4).map((item) {
                final sectionColor =
                    _getSectionColor(item.section);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),

                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 38,
                        decoration: BoxDecoration(
                          color: sectionColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.concept,
                              style: AppTextStyles.medium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            const SizedBox(height: 3),

                            Text(
                              _getSectionName(item.section),
                              style: AppTextStyles.regular.copyWith(
                                color: sectionColor,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(
                        '\$${item.amount.toStringAsFixed(2)}',
                        style: AppTextStyles.medium.copyWith(
                          color: sectionColor,
                        ),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
