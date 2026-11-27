import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PeriodicIncomeSelector extends StatefulWidget {
  final String label;

  final Function(
    int quantity,
    String unit,
  )? onChanged;

  const PeriodicIncomeSelector({
    super.key,
    required this.label,
    this.onChanged,
  });

  @override
  State<PeriodicIncomeSelector> createState() =>
      _PeriodicIncomeSelectorState();
}

class _PeriodicIncomeSelectorState
    extends State<PeriodicIncomeSelector> {
  int? quantity;

  String? unit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTextStyles.medium.copyWith(
            fontSize: 18,
            color: AppColors.principalText,
          ),
        ),

        const SizedBox(height: 6),

        InkWell(
          onTap: _showPeriodicModal,
          child: Container(
            height: 50,
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            decoration: BoxDecoration(
              color:
                  AppColors.secondaryContainer,
              border: Border.all(
                color: AppColors.border1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    quantity == null ||
                            unit == null
                        ? ''
                        : '$quantity $unit',
                    style:
                        AppTextStyles.regular
                            .copyWith(
                      color: AppColors
                          .principalText,
                    ),
                  ),
                ),

                Icon(
                  Icons.keyboard_arrow_down,
                  color:
                      AppColors.principalText,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showPeriodicModal() async {
    final quantityController =
        TextEditingController(
      text:
          quantity == null ? '' : '$quantity',
    );

    String selectedUnit =
        unit ?? 'Meses';

    await showDialog(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder:
              (context, setModalState) {
            return AlertDialog(
              backgroundColor:
                  AppColors.secondaryContainer,

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
                side: BorderSide(
                  color:
                      AppColors.border1,
                ),
              ),

              content: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  TextField(
                    controller:
                        quantityController,
                    keyboardType:
                        TextInputType.number,
                    style:
                        AppTextStyles
                            .regular,
                    decoration:
                        InputDecoration(
                      labelText:
                          'Cantidad',
                      filled: true,
                      fillColor:
                          AppColors
                              .principalContainer,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  DropdownButtonFormField<
                      String>(
                    value: selectedUnit,

                    decoration:
                        InputDecoration(
                      filled: true,
                      fillColor:
                          AppColors
                              .principalContainer,
                    ),

                    items: const [
                      DropdownMenuItem(
                        value: 'Días',
                        child:
                            Text('Días'),
                      ),
                      DropdownMenuItem(
                        value:
                            'Semanas',
                        child: Text(
                          'Semanas',
                        ),
                      ),
                      DropdownMenuItem(
                        value:
                            'Quincenas',
                        child: Text(
                          'Quincenas',
                        ),
                      ),
                      DropdownMenuItem(
                        value:
                            'Meses',
                        child:
                            Text('Meses'),
                      ),
                      DropdownMenuItem(
                        value:
                            'Años',
                        child:
                            Text('Años'),
                      ),
                    ],

                    onChanged: (value) {
                      if (value == null)
                        return;

                      setModalState(() {
                        selectedUnit =
                            value;
                      });
                    },
                  ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                  child:
                      const Text('Cancel'),
                ),

                TextButton(
                  onPressed: () {
                    setState(() {
                      quantity = int.tryParse(
                        quantityController
                            .text,
                      );

                      unit =
                          selectedUnit;
                    });

                    widget.onChanged?.call(
                      quantity ?? 0,
                      unit ?? '',
                    );

                    Navigator.pop(
                      context,
                    );
                  },
                  child:
                      const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}