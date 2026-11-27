import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../screens/income.dart';
import '../screens/expenses.dart';
import '../screens/savings.dart';
import '../screens/budgets.dart';

class FloatingAddButton extends StatefulWidget {
  const FloatingAddButton({
    super.key,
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
    return Stack(
      alignment: Alignment.bottomRight,

      children: [
        if (isOpen)
          Positioned(
            bottom: 80,
            right: 0,

            child: Container(
              width: 250,

              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color:
                    AppColors.secondaryContainer,

                border: Border.all(
                  color:
                      AppColors.border1,
                ),

                borderRadius:
                    BorderRadius.circular(
                  10,
                ),
              ),

              child: Column(
                mainAxisSize:
                    MainAxisSize.min,

                children: [
                  _buildMenuButton(
                    context,
                    text: 'Income',
                    screen:
                        const Income(),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  _buildMenuButton(
                    context,
                    text: 'Expense',
                    screen:
                        const Expenses(),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  _buildMenuButton(
                    context,
                    text: 'Savings',
                    screen:
                        const Savings(),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  _buildMenuButton(
                    context,
                    text: 'Budget',
                    screen:
                        const Budgets(),
                  ),
                ],
              ),
            ),
          ),

        Container(
          width: 64,
          height: 64,

          decoration: BoxDecoration(
            color: AppColors.addColor,

            shape: BoxShape.circle,
          ),

          child: Material(
            color: Colors.transparent,

            child: InkWell(
              customBorder:
                  const CircleBorder(),

              onTap: toggleMenu,

              child: Center(
                child: Icon(
                  Icons.add,

                  size: 48,

                  color: AppColors
                      .principalContainer,
                ),
              ),
            ),
          ),
        ),
      ],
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
        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(
              builder: (_) => screen,
            ),
          );

          setState(() {
            isOpen = false;
          });
        },

        style: OutlinedButton.styleFrom(
          backgroundColor:
              AppColors
                  .principalContainer,

          side: BorderSide(
            color: AppColors.addColor,
            width: 2,
          ),

          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(
              6,
            ),
          ),

          overlayColor:
              Colors.transparent,
        ),

        child: Text(
          text,

          style:
              AppTextStyles.regular
                  .copyWith(
            color:
                AppColors.addColor,

            fontSize: 24,
          ),
        ),
      ),
    );
  }
}