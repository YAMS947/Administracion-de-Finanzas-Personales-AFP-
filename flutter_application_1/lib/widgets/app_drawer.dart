import 'package:flutter/material.dart';

import '../screens/configuration.dart';
import '../screens/login.dart';
import '../screens/statistics.dart';
import '../screens/administration.dart';
import '../screens/notifications.dart';

import '../theme/app_colors.dart';

import '../services/session_service.dart';

import 'app_drawer_button.dart';

class AppDrawer extends StatefulWidget {
  final SessionService sessionService;

  const AppDrawer({
    super.key,
    required this.sessionService,
  });

  @override
  State<AppDrawer> createState() =>
      _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  String userText = 'Login';

  @override
  void initState() {
    super.initState();

    loadUser();
  }

  Future<void> loadUser() async {
    final hasSession =
        await widget.sessionService.hasSession();

    if (!hasSession) return;

    final username =
        await widget.sessionService.getUsername();

    if (!mounted || username == null) return;

    setState(() {
      userText = username;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.secondaryContainer,

      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [
              AppDrawerButton(
                text: 'Statistics',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Statistics(
                        sessionService: widget.sessionService,
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              AppDrawerButton(
                text: 'Administration',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Administration(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // NOTIFICATIONS
              AppDrawerButton(
                text: 'Notifications',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Notifications(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              AppDrawerButton(
                text: userText,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Login(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              AppDrawerButton(
                text: 'Configuration',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const Configuration(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
