import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppFooter extends StatelessWidget {
  final bool enabled;

  const AppFooter({
    super.key,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      color: AppColors.principal,
      child: Center(
        child: IconButton(
          onPressed: enabled
              ? () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                }
              : null,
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