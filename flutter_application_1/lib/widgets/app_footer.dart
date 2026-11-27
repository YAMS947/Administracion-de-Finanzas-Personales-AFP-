import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,

      color: AppColors.principal,

      child: Center(
        child: IconButton(
          onPressed: () {

            Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (route) => false,
            );
          },

          icon: Icon(
            Icons.home_rounded,

            size: 40,

            color: AppColors.secondary,
          ),
        ),
      ),
    );
  }
}