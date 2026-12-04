import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_drawer.dart';
import '../widgets/recent_items_section.dart';

import '../services/administration_service.dart';
import '../services/dummy_session_service.dart';

import '../models/record_list_item.dart';
import '../models/record_section.dart';

class Administration extends StatefulWidget {
  final int userId;

  const Administration({
    super.key,
    this.userId = 1,
  });

  @override
  State<Administration> createState() => _AdministrationState();
}

class _AdministrationState extends State<Administration> {
  final AdministrationService _administrationService = AdministrationService();

  Map<RecordSection, List<RecordListItem>> _sectionsData = {
    RecordSection.expenses: const [],
    RecordSection.incomes: const [],
    RecordSection.savings: const [],
    RecordSection.budgets: const [],
  };

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSections();
  }

  Future<void> _loadSections() async {
    try {
      final data = await _administrationService.loadAllSections(
        userId: widget.userId,
      );
      if (!mounted) return;
      setState(() {
        _sectionsData = data;
        _isLoading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudieron cargar los movimientos.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: AppDrawer(
        sessionService: DummySessionService(),
      ),
      body: Builder(
        builder: (context) {
          return Column(
            children: [
              AppHeader(
                onMenuPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : RefreshIndicator(
                        onRefresh: _loadSections,
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            children: [
                              Center(
                                child: Text(
                                  'Administrar Movimientos',
                                  style: AppTextStyles.bold.copyWith(
                                    fontSize: 24,
                                    color: AppColors.titleText,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              RecentItemsSection(
                                title: 'Gastos',
                                items: _sectionsData[RecordSection.expenses] ??
                                    const [],
                              ),
                              const SizedBox(height: 32),
                              RecentItemsSection(
                                title: 'Ingresos',
                                items: _sectionsData[RecordSection.incomes] ??
                                    const [],
                              ),
                              const SizedBox(height: 32),
                              RecentItemsSection(
                                title: 'Ahorros',
                                items: _sectionsData[RecordSection.savings] ??
                                    const [],
                              ),
                              const SizedBox(height: 32),
                              RecentItemsSection(
                                title: 'Presupuestos',
                                items: _sectionsData[RecordSection.budgets] ??
                                    const [],
                              ),
                            ],
                          ),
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