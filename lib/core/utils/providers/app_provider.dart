import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../utils/providers/theme_provider.dart';
import '../../utils/providers/password_visibility_provider.dart';
import '../../utils/providers/loading_provider.dart';
import '../../utils/providers/loading_text_provider.dart';
import '../../utils/providers/bottom_nav_provider.dart';
import '../../utils/providers/app_flow_provider.dart';
import '../../utils/providers/task_provider.dart';
import '../../utils/providers/auth_provider/auth_provider.dart';

class AppProviders {
  AppProviders._();

  static List<SingleChildWidget> providers = [
    ChangeNotifierProvider<ThemeProvider>(create: (_) => ThemeProvider()),

    ChangeNotifierProvider<PasswordVisibilityProvider>(
      create: (_) => PasswordVisibilityProvider(),
    ),

    ChangeNotifierProvider<LoadingProvider>(create: (_) => LoadingProvider()),
    ChangeNotifierProvider<LoadingTextProvider>(
      create: (_) => LoadingTextProvider(),
    ),
    ChangeNotifierProvider<NavProvider>(create: (_) => NavProvider()),
    ChangeNotifierProvider<AppFlowProvider>(create: (_) => AppFlowProvider()),
    ChangeNotifierProvider<TaskProvider>(create: (_) => TaskProvider()),
    ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
  ];
}
