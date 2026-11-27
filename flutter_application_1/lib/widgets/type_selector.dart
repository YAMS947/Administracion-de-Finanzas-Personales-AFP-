import 'package:flutter/material.dart';

import '../models/type_item.dart';
import '../repositories/type_repository.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import 'dialogs/create_type_dialog.dart';

enum TypeSelectorMode {
  income,
  expense,
}

class TypeSelector
    extends StatefulWidget {
  final String label;

  final int userId;

  final TypeSelectorMode mode;

  final Function(TypeItem)?
      onChanged;

  const TypeSelector({
    super.key,
    required this.label,
    required this.userId,
    required this.mode,
    this.onChanged,
  });

  @override
  State<TypeSelector> createState() =>
      _TypeSelectorState();
}

class _TypeSelectorState
    extends State<TypeSelector> {
  final repository =
      TypeRepository();

  List<TypeItem> types = [];

  TypeItem? selectedType;

  @override
  void initState() {
    super.initState();
    loadTypes();
  }

  Future<void> loadTypes() async {
    final result =
        await repository.getTypes(
      mode: widget.mode,
      userId: widget.userId,
    );

    setState(() {
      types = result;
    });
  }

  Future<void> openSelector() async {
    await showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
        backgroundColor:
            AppColors
                .secondaryContainer,

        content: SizedBox(
          width: 300,

          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [
              ...types.map(
                (type) => ListTile(
                  title: Text(
                    type.name,

                    style:
                        AppTextStyles
                            .regular,
                  ),

                  trailing:
                      Container(
                    width: 25,
                    height: 25,

                    decoration:
                        BoxDecoration(
                      color: Color(
                        int.parse(
                          '0xFF${type.color}',
                        ),
                      ),

                      border:
                          Border.all(
                        color:
                            AppColors
                                .border1,
                      ),
                    ),
                  ),

                  onTap: () {
                    setState(() {
                      selectedType =
                          type;
                    });

                    widget.onChanged
                        ?.call(
                      type,
                    );

                    Navigator.pop(
                      context,
                    );
                  },
                ),
              ),

              ListTile(
                title: Text(
                  'Add New',

                  style:
                      AppTextStyles
                          .regular,
                ),

                trailing:
                    CircleAvatar(
                  backgroundColor:
                      AppColors
                          .addColor,

                  child: Icon(
                    Icons.add,
                    color: AppColors
                        .principalContainer,
                  ),
                ),

                onTap:
                    () async {
                  final result =
                      await showDialog<
                          bool>(
                    context:
                        context,

                    builder:
                        (_) =>
                            CreateTypeDialog(
                      mode:
                          widget
                              .mode,

                      userId:
                          widget
                              .userId,
                    ),
                  );

                  if (result ==
                      true) {
                    await loadTypes();

                    if (mounted) {
                      Navigator.pop(
                        context,
                      );

                      openSelector();
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          widget.label,

          style:
              AppTextStyles.medium,
        ),

        const SizedBox(
          height: 6,
        ),

        InkWell(
          onTap: openSelector,

          child: Container(
            height: 50,

            padding:
                const EdgeInsets
                    .symmetric(
              horizontal: 12,
            ),

            decoration:
                BoxDecoration(
              color: AppColors
                  .secondaryContainer,

              border: Border.all(
                color:
                    AppColors
                        .border1,
              ),
            ),

            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedType
                            ?.name ??
                        '',

                    style:
                        AppTextStyles
                            .regular,
                  ),
                ),

                Icon(
                  Icons
                      .keyboard_arrow_down,
                  color: AppColors
                      .principalText,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}