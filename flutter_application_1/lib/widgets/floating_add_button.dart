import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../screens/income.dart';
import '../screens/expenses.dart';
import '../screens/savings.dart';
import '../screens/budgets.dart';
import '../services/session_service.dart';

class FloatingAddButton extends StatefulWidget {
  final SessionService? sessionService;

  final VoidCallback? onRefresh;

  const FloatingAddButton({
    super.key,
    this.sessionService,
    this.onRefresh,
  });

  @override
  State<FloatingAddButton> createState() =>
      _FloatingAddButtonState();
}

class _FloatingAddButtonState
    extends State<FloatingAddButton> {
  bool isOpen = false;

  void toggleMenu() {
    setState(() {
      isOpen = !isOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: isOpen ? 370 : 64,
      child: Stack(
        alignment: Alignment.bottomRight,
        clipBehavior: Clip.none,
        children: [
          if (isOpen)
            Positioned(
              bottom: 75,
              right: 0,
              child: Container(
                width: 250,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  border: Border.all(
                    color: AppColors.border1,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildMenuButton(
                      context,
                      text: 'Ingreso',
                      screen: const Income(),
                    ),
                    const SizedBox(height: 15),
                    _buildMenuButton(
                      context,
                      text: 'Gasto',
                      screen: const Expenses(),
                    ),
                    const SizedBox(height: 15),
                    _buildMenuButton(
                      context,
                      text: 'Ahorro',
                      screen: Savings(
                        sessionService: widget.sessionService,
                      ),
                    ),
                    const SizedBox(height: 15),
                    _buildMenuButton(
                      context,
                      text: 'Presupuesto',
                      screen: const Budgets(),
                    ),
                  ],
                ),
              ),
            ),
          SizedBox(
            width: 64,
            height: 64,
            child: FloatingActionButton(
              onPressed: toggleMenu,
              backgroundColor: AppColors.addColor,
              shape: const CircleBorder(),
              child: Icon(
                isOpen ? Icons.close : Icons.add,
                size: 40,
                color: AppColors.principalContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context, {
    required String text,
    required Widget screen,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: OutlinedButton(
        onPressed: () async {

          setState(() {
            isOpen = false;
          });

          final result =
              await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => screen,
            ),
          );

          if (result == true) {

            widget.onRefresh?.call();

          }
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.principalContainer,
          side: BorderSide(
            color: AppColors.addColor,
            width: 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Text(
          text,
          style: AppTextStyles.regular.copyWith(
            color: AppColors.addColor,
            fontSize: 24,
          ),
        ),
      ),
    );
  }
}