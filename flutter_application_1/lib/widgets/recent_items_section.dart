import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../models/record_list_item.dart';

import 'record_list_popup.dart';

class RecentItemsSection
    extends StatelessWidget {
  final String title;

  final List<RecordListItem>
      items;

  const RecentItemsSection({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: () {

        showDialog(
          context: context,

          barrierDismissible:
              true,

          builder: (_) =>
              RecordListPopup(
            title: title,
            items: items,
          ),
        );
      },

      child: Container(
        width: double.infinity,

        padding:
            const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color:
              AppColors.secondaryContainer,

          border: Border.all(
            color:
                AppColors.border1,
          ),
        ),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              title,

              style:
                  AppTextStyles.medium,
            ),

            const SizedBox(
              height: 10,
            ),

            ...items.take(4).map(
                  (item) => Padding(
                    padding:
                        const EdgeInsets.only(
                      bottom: 8,
                    ),

                    child: Text(
                      '${item.concept} - ${item.amount}',

                      style:
                          AppTextStyles.regular,
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }
}