import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppCheckbox extends StatelessWidget {

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  final double fontSize;
  final double boxSize;
  final double spacing;

  const AppCheckbox({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.fontSize = 24,
    this.boxSize = 40,
    this.spacing = 20,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,

      children: [

        Text(
          label,
          style: AppTextStyles.bold.copyWith(
            color: AppColors.principalText,
            fontSize: fontSize,
          ),
        ),

        SizedBox(width: spacing),

        InkWell(
          onTap: () {
            onChanged(!value);
          },

          child: Container(
            width: boxSize,
            height: boxSize,

            decoration: BoxDecoration(
              color: AppColors.principalContainer,
              border: Border.all(
                color: AppColors.border1,
              ),
            ),

            child: value
                ? Icon(
                    Icons.check,
                    size: boxSize * 0.7,
                    color: AppColors.principal,
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
