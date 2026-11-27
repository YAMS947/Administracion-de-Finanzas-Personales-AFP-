import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class HamburgerButton extends StatelessWidget {
  final VoidCallback onPressed;

  const HamburgerButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,

      icon: Icon(
        Icons.menu,
        size: 42,
        color: AppColors.secondary,
      ),
    );
  }
}