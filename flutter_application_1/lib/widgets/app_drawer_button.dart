import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class AppDrawerButton extends StatelessWidget {
  final String text;

  final VoidCallback onPressed;

  const AppDrawerButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,

      child: OutlinedButton(
        onPressed: onPressed,

        style: OutlinedButton.styleFrom(
          backgroundColor:
              AppColors.principalContainer,

          side: BorderSide(
            color: AppColors.addColor,
            width: 2,
          ),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              8,
            ),
          ),
        ),

        child: Text(
          text,

          style:
              AppTextStyles.regular
                  .copyWith(
            color: AppColors.addColor,
            fontSize: 28,
          ),
        ),
      ),
    );
  }
}
