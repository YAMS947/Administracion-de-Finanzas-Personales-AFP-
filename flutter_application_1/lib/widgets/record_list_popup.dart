import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../models/record_list_item.dart';

import 'record_detail_popup.dart';

class RecordListPopup
    extends StatelessWidget {
  final String title;

  final List<RecordListItem>
      items;

  const RecordListPopup({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor:
          AppColors.secondaryContainer,

      content: SizedBox(
        width: 320,

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            Text(
              title,

              style:
                  AppTextStyles.medium,
            ),

            const SizedBox(
              height: 16,
            ),

            ...items.map(
              (item) =>
                  Padding(
                padding:
                    const EdgeInsets.only(
                  bottom: 12,
                ),

                child:
                    GestureDetector(
                  onTap: () {
                    showDialog(
                      context:
                          context,

                      barrierDismissible:
                          true,

                      builder:
                          (_) =>
                              RecordDetailPopup(
                        item:
                            item,
                      ),
                    );
                  },

                  child: Text(
                    '${item.concept} - ${item.amount}',

                    style:
                        AppTextStyles.regular,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}