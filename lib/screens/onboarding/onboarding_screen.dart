import 'package:flutter/material.dart';

import 'package:taskmaster/core/utils/routes/app_routes_names.dart';
import 'package:taskmaster/models/particle_model.dart';
import 'package:taskmaster/widgets/onboarding_widgets/particles.dart';
import 'package:taskmaster/widgets/onboarding_widgets/tilt_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();
  double page = 0;

  late final List<ProParticle> particles;

  @override
  void initState() {
    super.initState();

    particles = List.generate(35, (_) => ProParticle.random());

    controller.addListener(() {
      setState(() {
        page = controller.page ?? 0;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (page.round() < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //particle layer is here
          ParticlesLayer(particles: particles),
          //onboarding pages are here
          PageView(
            controller: controller,
            children: [
              TiltPage(
                page: page,
                pageIndex: 0,
                icon: Icons.list_alt,
                title: "Organize Everything",
                desc: "Manage tasks like a pro with structured workflows.",
                buttonText: "Next",
                onPressed: _nextPage,
              ),

              TiltPage(
                page: page,
                pageIndex: 1,
                icon: Icons.trending_up,
                title: "Boost Productivity",
                desc: "Track progress and achieve more every day.",
                buttonText: "Next",
                onPressed: _nextPage,
              ),

              TiltPage(
                page: page,
                pageIndex: 2,
                icon: Icons.notifications,
                title: "Smart Reminders",
                desc: "Never miss deadlines with smart notifications.",
                buttonText: "Get Started",
                onPressed: () {
                  Navigator.pushReplacementNamed(context, AppRouteName.login);
                },
              ),
            ],
          ),
          //skip button is here
          Positioned(
            top: 55,
            right: 20,
            child: TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRouteName.login);
              },
              child: Text(
                "Skip",
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
