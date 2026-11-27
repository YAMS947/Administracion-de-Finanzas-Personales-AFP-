import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppDatePicker extends StatefulWidget {
  final String label;

  final Function(DateTime)? onChanged;

  const AppDatePicker({
    super.key,
    required this.label,
    this.onChanged,
  });

  @override
  State<AppDatePicker> createState() =>
      _AppDatePickerState();
}

class _AppDatePickerState
    extends State<AppDatePicker> {

  DateTime? selectedDate;

  Future<void> selectDate() async {
    final date =
        await showDatePicker(
      context: context,

      initialDate:
          selectedDate ??
          DateTime.now(),

      firstDate:
          DateTime(2000),

      lastDate:
          DateTime(2100),
    );

    if (date == null) {
      return;
    }

    setState(() {
      selectedDate = date;
    });

    widget.onChanged?.call(date);
  }

  String get formattedDate {

    if (selectedDate == null) {
      return 'DD/MM/AAAA';
    }

    return
        '${selectedDate!.day.toString().padLeft(2, '0')}/'
        '${selectedDate!.month.toString().padLeft(2, '0')}/'
        '${selectedDate!.year}';
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Text(
          widget.label,

          style:
              AppTextStyles.medium.copyWith(
            fontSize: 18,
            color:
                AppColors.principalText,
          ),
        ),

        const SizedBox(
          height: 6,
        ),

        InkWell(
          onTap: selectDate,

          child: Container(
            height: 60,

            width: double.infinity,

            alignment:
                Alignment.center,

            decoration:
                BoxDecoration(
              color:
                  AppColors.principalContainer,

              border: Border.all(
                color:
                    AppColors.border1,
              ),
            ),

            child: Text(
              formattedDate,

              style:
                  AppTextStyles.regular.copyWith(
                fontSize: 24,
                color:
                    AppColors.principalText,
              ),
            ),
          ),
        ),
      ],
    );
  }
}