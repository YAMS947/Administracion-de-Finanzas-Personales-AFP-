import 'package:flutter/material.dart';

import '../../repositories/type_repository.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

import '../type_selector.dart';
import '../primary_button.dart';
import '../secondary_button.dart';

class CreateTypeDialog extends StatefulWidget {
  final TypeSelectorMode mode;
  final int userId;

  const CreateTypeDialog({
    super.key,
    required this.mode,
    required this.userId,
  });

  @override
  State<CreateTypeDialog> createState() =>
      _CreateTypeDialogState();
}

class _CreateTypeDialogState
    extends State<CreateTypeDialog> {
  final TextEditingController
      nameController =
      TextEditingController();

  final repository = TypeRepository();

  String? selectedColor;

  final colors = [
    'F44336',
    'E91E63',
    '9C27B0',
    '673AB7',
    '3F51B5',
    '2196F3',
    '00BCD4',
    '009688',
    '4CAF50',
    '8BC34A',
    'FFC107',
    'FF9800',
  ];

  Future<void> saveType() async {
    final name =
        nameController.text.trim();

    if (name.isEmpty) {
      return;
    }

    if (selectedColor == null) {
      return;
    }

    await repository.createType(
      mode: widget.mode,
      userId: widget.userId,
      name: name,
      color: selectedColor!,
    );

    if (mounted) {
      Navigator.pop(
        context,
        true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor:
          AppColors.secondaryContainer,

      content: SizedBox(
        width: 300,

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            TextField(
              controller:
                  nameController,

              style:
                  AppTextStyles.regular,

              decoration:
                  const InputDecoration(
                labelText:
                    'Concept',
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children:
                  colors.map((hex) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedColor =
                          hex;
                    });
                  },

                  child: Container(
                    width: 36,
                    height: 36,

                    decoration:
                        BoxDecoration(
                      color: Color(
                        int.parse(
                          '0xFF$hex',
                        ),
                      ),

                      border:
                          Border.all(
                        color: selectedColor ==
                                hex
                            ? Colors
                                .black
                            : Colors
                                .transparent,
                        width: 2,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(
              height: 25,
            ),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment
                      .spaceBetween,

              children: [
                Expanded(
                  child:
                      SecondaryButton(
                    text: 'Cancel',

                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child:
                      PrimaryButton(
                    text: 'Confirm',

                    onPressed:
                        saveType,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}