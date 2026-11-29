import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/recent_items_section.dart';

import '../services/dummy_session_service.dart';

import '../models/record_list_item.dart';
import '../models/record_section.dart';

class Administration extends StatelessWidget {
  const Administration({
    super.key,
  });

  List<RecordListItem> loadRecentItems(
    RecordSection section,
  ) {
    return [
      RecordListItem(
        id: 1,
        concept:
            'Oxxo Hidalgo Constitución Av Nte 35000 144',
        amount: 300.00,
        section: section,
      ),

      RecordListItem(
        id: 2,
        concept: 'Registro 2',
        amount: 0,
        section: section,
      ),

      RecordListItem(
        id: 3,
        concept: 'Registro 3',
        amount: 0,
        section: section,
      ),

      RecordListItem(
        id: 4,
        concept: 'Registro 4',
        amount: 0,
        section: section,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      drawer: AppDrawer(
        sessionService:
            DummySessionService(),
      ),

      body: Builder(
        builder: (context) {

          return Column(
            children: [

              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context)
                      .openDrawer();
                },
              ),

              Expanded(
                child:
                    SingleChildScrollView(
                  padding:
                      const EdgeInsets.all(
                    24,
                  ),

                  child: Column(
                    children: [

                      Center(
                        child: Text(
                          'Administrar Movimientos',

                          style:
                              AppTextStyles.bold
                                  .copyWith(
                            fontSize: 24,

                            color: AppColors
                                .titleText,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      RecentItemsSection(
                        title: 'Gastos',

                        items:
                            loadRecentItems(
                          RecordSection
                              .expenses,
                        ),
                      ),

                      const SizedBox(
                        height: 32,
                      ),

                      RecentItemsSection(
                        title: 'Ingresos',

                        items:
                            loadRecentItems(
                          RecordSection
                              .incomes,
                        ),
                      ),

                      const SizedBox(
                        height: 32,
                      ),

                      RecentItemsSection(
                        title: 'Ahorros',

                        items:
                            loadRecentItems(
                          RecordSection
                              .savings,
                        ),
                      ),

                      const SizedBox(
                        height: 32,
                      ),

                      RecentItemsSection(
                        title:
                            'Presupuestos',

                        items:
                            loadRecentItems(
                          RecordSection
                              .budgets,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const AppFooter(),
            ],
          );
        },
      ),
    );
  }
}