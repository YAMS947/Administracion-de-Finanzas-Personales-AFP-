import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/floating_add_button.dart';
import '../widgets/app_input.dart';
import '../widgets/recent_items_section.dart';

import '../services/database_session_service.dart';

class Principal extends StatefulWidget {

  const Principal({
    super.key,
  });

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {

  final DatabaseSessionService _sessionService =
      DatabaseSessionService();

  final TextEditingController dineroController =
      TextEditingController(text: '\$0.00');

  final TextEditingController gastosController =
      TextEditingController(text: '\$0.00');

  String username = 'Usuario';

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {

    final name =
        await _sessionService.getUsername();

    if (!mounted) return;

    setState(() {
      username = name ?? 'Usuario';
    });
  }

  @override
  void dispose() {

    dineroController.dispose();
    gastosController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,

      drawer: AppDrawer(
        sessionService: _sessionService,
      ),

      body: Builder(
        builder: (context) {

          return Stack(
            children: [

              Column(
                children: [

                  AppHeader(
                    onMenuPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24),

                      child: Column(
                        children: [

                          Center(
                            child: Text(
                              '¡Hola De Nuevo $username!',

                              style: AppTextStyles.bold.copyWith(
                                fontSize: 24,
                                color: AppColors.titleText,
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          AppInput(
                            label: 'Dinero Actual',
                            controller: dineroController,
                            readOnly: true,
                          ),

                          const SizedBox(height: 20),

                          AppInput(
                            label: 'Gastos De Hoy',
                            controller: gastosController,
                            readOnly: true,
                          ),

                          const SizedBox(height: 20),

                          const RecentItemsSection(
                            title: 'Movimientos Recientes',
                            items: [],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const AppFooter(),
                ],
              ),

              Positioned(
                bottom: 85,
                right: 15,
                child: FloatingAddButton(),
              ),
            ],
          );
        },
      ),
    );
  }
}
