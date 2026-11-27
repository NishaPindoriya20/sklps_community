import 'dart:io';

import 'package:flutter/material.dart';
import 'core/constants/app_strings.dart';
import 'core/routes/app_routes.dart';
import 'core/services/session_manager.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load saved session from disk (persisted across app restarts)
  await SessionManager.loadSession();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: MaterialApp(title: AppStrings.appName, debugShowCheckedModeBanner: false, theme: AppTheme.lightTheme, initialRoute: AppRoutes.initial, onGenerateRoute: AppRoutes.onGenerateRoute),
    );
  }
}
