import 'package:flutter/material.dart';

import 'glass_icon.dart';
import 'morphing_dots.dart';
import 'tilt_card.dart';
import '../buttons/glass_button.dart';
import '../../core/utils/app_sizes/app_spacing.dart';

class TiltPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final String buttonText;
  final double page;
  final int pageIndex;
  final VoidCallback onPressed;

  const TiltPage({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
    required this.buttonText,
    required this.page,
    required this.pageIndex,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallHeight = size.height < 700;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: TiltCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GlassIcon(icon: icon),
                          SizedBox(height: isSmallHeight ? 18 : 28),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          AppSpacing.h12,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              desc,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                MorphingDotsIndicator(page: page),
                SizedBox(height: isSmallHeight ? 16 : 24),
                SizedBox(
                  width: double.infinity,
                  child: AppGlassButton(text: buttonText, onPressed: onPressed),
                ),
                SizedBox(height: isSmallHeight ? 10 : 20),
              ],
            );
          },
        ),
      ),
    );
  }
}
