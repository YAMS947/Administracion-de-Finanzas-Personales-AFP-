import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppCheckbox extends StatelessWidget {
  final String label;

  final bool value;

  final ValueChanged<bool> onChanged;

  const AppCheckbox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment:
          MainAxisAlignment.center,

      children: [

        Text(
          label,

          style:
              AppTextStyles.bold.copyWith(
            color:
                AppColors.principalText,

            fontSize: 24,
          ),
        ),

        const SizedBox(
          width: 20,
        ),

        InkWell(
          onTap: () {
            onChanged(!value);
          },

          child: Container(
            width: 40,
            height: 40,

            decoration: BoxDecoration(
              color:
                  AppColors.principalContainer,

              border: Border.all(
                color:
                    AppColors.border1,
              ),
            ),

            child: value
                ? Icon(
                    Icons.check,

                    size: 28,

                    color:
                        AppColors.principal,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}