import 'package:flutter/material.dart';
import 'package:hi_nime/config/routes/app_route.dart';
import 'package:hi_nime/core/theme/app_theme.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRoutes.router,
      theme: ThemeClass.lightTheme,
    );
  }
}
