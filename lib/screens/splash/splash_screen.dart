import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../widgets/splash_widgets/animated_logo.dart';
import '../../widgets/app_widgets/animated_back_ground.dart';
import '../../core/utils/app_sizes/app_spacing.dart';

import '../../core/utils/providers/app_flow_provider.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> fade;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    fade = CurvedAnimation(
      parent: controller,
      curve: Curves.easeInOut,
    );

    controller.forward();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final flow = context.read<AppFlowProvider>();

      await flow.initApp();

      if (!mounted) return;

      if (flow.goToOnboarding) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const OnboardingScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: AnimatedBackground(),
          ),
          Center(
            child: FadeTransition(
              opacity: fade,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Hero(
                    tag: 'taskflow_logo',
                    child: AnimatedLogo(),
                  ),

                  AppSpacing.h16,

                  Text(
                    'Task Master',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),

                  AppSpacing.h12,

                  Text(
                    'Organize Your Life',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}