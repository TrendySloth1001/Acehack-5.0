import 'package:flutter/material.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const AcehackApp());
}

class AcehackApp extends StatelessWidget {
  const AcehackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Acehack',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.neonDark,
      themeMode: ThemeMode.dark,
      routerConfig: appRouter,
    );
  }
}
