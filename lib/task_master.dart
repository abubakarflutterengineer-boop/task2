import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskmaster/core/theme/app_theme.dart';
import 'package:taskmaster/core/utils/providers/theme_provider.dart';
import 'package:taskmaster/core/utils/routes/app_routes.dart';
import 'package:taskmaster/core/utils/routes/app_routes_names.dart';

class TaskMaster extends StatelessWidget {
  const TaskMaster({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Task Manager',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          themeAnimationCurve: Curves.easeInOut,
          themeAnimationDuration: const Duration(
            milliseconds: 300,
          ),
          initialRoute: AppRouteName.splash,
          onGenerateRoute: AppRoutes.generateRoute,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(1),
              ),
              child: child!,
            );
          },
        );
      },
    );
  }
}