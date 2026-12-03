import 'package:flutter/material.dart';

import '../models/record_list_item.dart';
import '../models/record_section.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import 'primary_button.dart';

class RecordDetailPopup extends StatelessWidget {
  final RecordListItem item;

  const RecordDetailPopup({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor:
          AppColors.secondaryContainer,

      content: SizedBox(
        width: 320,

        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    switch (item.section) {
      case RecordSection.expenses:
        return _expenseContent();

      case RecordSection.incomes:
        return _incomeContent();

      case RecordSection.savings:
        return _savingContent();

      case RecordSection.budgets:
        return _budgetContent();
    }
  }

  Widget _label(String text) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 18,
      ),
      child: Text(
        text,
        style:
            AppTextStyles.regular,
      ),
    );
  }

  Widget _expenseContent() {
    return Column(
      mainAxisSize:
          MainAxisSize.min,

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          'Gasto ${item.concept}',
          style:
              AppTextStyles.medium,
        ),

        const SizedBox(height: 24),

        _label('Monto: \$${item.amount.toStringAsFixed(2)}'),

        _label('Fecha:'),

        _label('Tipo: Gasto'),

        _label('Recurrencia:'),
      ],
    );
  }

  Widget _incomeContent() {
    return Column(
      mainAxisSize:
          MainAxisSize.min,

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          'Ingreso ${item.concept}',
          style:
              AppTextStyles.medium,
        ),

        const SizedBox(height: 24),

        _label('Monto: \$${item.amount.toStringAsFixed(2)}'),

        _label('Fecha:'),

        _label('Tipo: Ingreso'), 

        _label('Recurrencia:'),
      ],
    );
  }

  Widget _savingContent() {
    return Column(
      mainAxisSize:
          MainAxisSize.min,

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          'Ahorro ${item.concept}',
          style:
              AppTextStyles.medium,
        ),

        const SizedBox(height: 24),

        _label('Meta:'),

        _label('Cantidad Actual:'),

        _label(
          'Apartado automático:',
        ),

        _label('Recurrencia:'),

        _label(
          'Siguiente apartado:',
        ),

        const SizedBox(height: 10),

        Center(
          child: PrimaryButton(
            text: 'Eliminar',
            onPressed: () {},
          ),
        ),
      ],
    );
  }

  Widget _budgetContent() {
    return Column(
      mainAxisSize:
          MainAxisSize.min,

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [
        Text(
          'Presupuesto ${item.concept}',
          style:
              AppTextStyles.medium,
        ),

        const SizedBox(height: 24),

        _label('Límite:'),

        _label('Inicio:'),

        _label('Fin:'),

        const SizedBox(height: 10),

        Center(
          child: PrimaryButton(
            text: 'Eliminar',
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}