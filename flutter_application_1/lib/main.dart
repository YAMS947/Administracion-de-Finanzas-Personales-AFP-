import 'package:flutter/material.dart';

import 'database/database_helper.dart';

import 'screens/principal.dart';
import 'screens/login.dart';

import 'services/database_session_service.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await DatabaseHelper.instance.database;

  final sessionService = DatabaseSessionService();

  final hasSession =
      await sessionService.hasSession();

  runApp(
    MainApp(
      hasSession: hasSession,
    ),
  );
}

class MainApp extends StatelessWidget {

  final bool hasSession;

  const MainApp({
    super.key,
    required this.hasSession,
  });

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: hasSession
          ? const Principal()
          : const Login(),
    );
  }
}
