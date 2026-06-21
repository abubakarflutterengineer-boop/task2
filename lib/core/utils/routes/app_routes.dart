import 'package:flutter/material.dart';
import 'package:taskmaster/screens/dashedboard/dashedboard.dart';

import '../routes/app_routes_names.dart';

import '../../../screens/splash/splash_screen.dart';
import '../../../screens/auth/login_screen.dart';
import '../../../screens/auth/register_screen.dart';
import '../../../screens/auth/forgot_password_screen.dart';
import '../../../screens/tasks/create_task_screen.dart';
import '../../../screens/profile/profile_screen.dart';
import '../../../screens/statistics/statistics_screen.dart';

class AppRoutes {
  AppRoutes._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouteName.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRouteName.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRouteName.register:
        return MaterialPageRoute(builder: (_) => RegisterScreen());
      case AppRouteName.forgotPassword:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());
      case AppRouteName.createTask:
        return MaterialPageRoute(builder: (_) => CreateTaskScreen());
      case AppRouteName.statsScreen:
        return MaterialPageRoute(builder: (_) => StatisticsScreen());
      case AppRouteName.profile:
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case AppRouteName.dashedBoard:
        return MaterialPageRoute(builder: (_) => DashboardScreen());
      // ===========================
      // Future Routes (Uncomment later)
      // ===========================

      // case AppRouteName.home:
      //   return MaterialPageRoute(
      //     builder: (_) => const HomeScreen(),
      //   );

      // case AppRouteName.addTask:
      //   return MaterialPageRoute(
      //     builder: (_) => const AddTaskScreen(),
      //   );

      // case AppRouteName.editTask:
      //   return MaterialPageRoute(
      //     builder: (_) => const EditTaskScreen(),
      //     settings: settings,
      //   );

      // case AppRouteName.analytics:
      //   return MaterialPageRoute(
      //     builder: (_) => const AnalyticsScreen(),
      //   );

      // case AppRouteName.taskDetails:
      //   return MaterialPageRoute(
      //     builder: (_) => const TaskDetailScreen(),
      //     settings: settings,
      //   );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
