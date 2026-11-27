import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';

import '../services/dummy_session_service.dart';

class Administration extends StatelessWidget {
  const Administration({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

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
                child: Padding(
                  padding:
                      const EdgeInsets.all(24),

                  child: Column(
                    children: [

                      Center(
                        child: Text(
                          'Administrar Movimientos',

                          style:
                              AppTextStyles.bold.copyWith(
                            fontSize: 24,

                            color:
                                AppColors.titleText,
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      // Contenido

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