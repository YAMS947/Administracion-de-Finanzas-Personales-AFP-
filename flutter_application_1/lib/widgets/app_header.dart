import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import 'hamburger_button.dart';

class AppHeader extends StatelessWidget {
  final VoidCallback onMenuPressed;

  const AppHeader({
    super.key,
    required this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,

      color: AppColors.principal,

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      child: SafeArea(
        bottom: false,

        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );
              },

              child: SvgPicture.asset(
                'assets/images/logo.svg',

                height: 60,

                fit: BoxFit.contain,
              ),
            ),

            const Spacer(),

            HamburgerButton(
              onPressed: onMenuPressed,
            ),
          ],
        ),
      ),
    );
  }
}