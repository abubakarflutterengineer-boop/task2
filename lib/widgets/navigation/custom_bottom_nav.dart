import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/providers/bottom_nav_provider.dart';
import '../../core/utils/app_sizes/app_radius.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  static const List<IconData> _icons = [
    CupertinoIcons.home,
    CupertinoIcons.add_circled,
    CupertinoIcons.gear_alt_fill,
    CupertinoIcons.chart_bar,
    CupertinoIcons.person,
  ];

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavProvider>();
    final currentIndex = nav.index;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: ClipRRect(
          borderRadius: AppRadius.bottomBar,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 25),
            child: Container(
              height: 75,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.35),
                borderRadius: AppRadius.bottomBar,
                border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              ),
              child: Row(
                children: List.generate(_icons.length, (index) {
                  final isActive = currentIndex == index;

                  return Expanded(
                    child: InkWell(
                      borderRadius: AppRadius.bottomBar1,
                      onTap: () {
                        context.read<NavProvider>().setIndex(index);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        alignment: Alignment.center,
                        child: Icon(
                          _icons[index],
                          size: isActive ? 35 : 28,
                          color: isActive ? Colors.redAccent : Colors.white70,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
