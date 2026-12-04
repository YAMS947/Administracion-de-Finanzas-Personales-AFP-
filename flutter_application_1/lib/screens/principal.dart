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
import '../services/principal_service.dart';
import '../services/session_service.dart';
import '../models/record_list_item.dart';

class Principal extends StatefulWidget {
  final SessionService? sessionService;

  const Principal({
    super.key,
    this.sessionService,
  });

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal>
   with WidgetsBindingObserver {

  late final SessionService _sessionService;

  late final PrincipalService _principalService;

  String username = 'Usuario';

  List<RecordListItem> recentItems = [];

  bool isLoading = true;

  String? errorMessage;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addObserver(this);

    _sessionService =
        widget.sessionService ??
        DatabaseSessionService();

    _principalService = PrincipalService(
      sessionService: _sessionService,
    );

    _loadPrincipalData();
    }

  Future<void> _loadPrincipalData() async {

    if (!mounted) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {

      final data =
          await _principalService
              .getPrincipalData();

      if (!mounted) return;

      setState(() {

        username =
            data.username;

        dineroController.text =
            '\$${data.balance.toStringAsFixed(2)}';

        gastosController.text =
            '\$${data.todayExpenses.toStringAsFixed(2)}';

        recentItems =
            data.recentItems;

        errorMessage = null;

        isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;

      setState(() {

        errorMessage =
            'No se pudieron cargar los datos financieros';

        isLoading = false;
      });
    }
  }

  final TextEditingController dineroController =
  TextEditingController(text: '\$0.00');

  final TextEditingController gastosController =
  TextEditingController(text: '\$0.00');

  @override
  void dispose() {
    WidgetsBinding.instance
      .removeObserver(this);

    dineroController.dispose();

    gastosController.dispose();

    super.dispose();
  }

  @override
    void didChangeAppLifecycleState(
      AppLifecycleState state,
    ) {

      if (state ==
          AppLifecycleState.resumed) {

        _loadPrincipalData();
      }
    }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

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
                      Scaffold.of(context)
                          .openDrawer();
                    },
                  ),

                  Expanded(
                    child: Padding(
                      padding:
                          const EdgeInsets.all(
                        24,
                      ),

                      child: Column(
                        children: [

                          Center(
                            child: Text(
                              '¡Hola De Nuevo $username!',

                              style: AppTextStyles
                                  .bold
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
// Dinero actual
                          AppInput(
                            label: 'Dinero Actual',
                            controller: dineroController,
                            readOnly: true,
                          ),

                          const SizedBox(
                            height: 20,
                          ),

// Gastos de hoy
                          AppInput(
                            label: 'Gastos De Hoy',
                            controller: gastosController,
                            readOnly: true,
                          ),

                          const SizedBox(
                            height: 20,
                          ),

                          // Movimientos recientes
                          if (isLoading)
                            const CircularProgressIndicator()
                          else if (errorMessage != null)
                            Text(errorMessage!)
                          else
                            RecentItemsSection(
                              title: 'Movimientos Recientes',
                              items: recentItems,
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

                child: FloatingAddButton(
                  sessionService: _sessionService,
                  onRefresh: () {
                    _loadPrincipalData();
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}