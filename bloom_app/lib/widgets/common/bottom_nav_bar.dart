import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/colors.dart';
import '../../providers/theme_provider.dart';

class CustomBottomNavBar extends ConsumerWidget {
  const CustomBottomNavBar({super.key, required this.currentIndex});

  final int currentIndex;

  String _locationForIndex(int index) {
    switch (index) {
      case 1:
        return '/lux-landing';
      case 2:
        return '/category';
      case 3:
        return '/order-history';
      case 4:
        return '/profile';
      case 0:
      default:
        return '/home';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLux = ref.watch(isLuxThemeActiveProvider);
    final navBarColor = isLux ? AppColors.luxBackground : Colors.white;
    final activeTextColor = isLux ? AppColors.luxAccent : AppColors.primary;
    final inactiveTextColor = isLux ? Colors.white60 : Colors.grey.shade500;

    return Material(
      elevation: 12,
      color: navBarColor,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: List.generate(5, (index) {
              final isActive = currentIndex == index;
              final activeColor = activeTextColor;
              final inactiveColor = inactiveTextColor;

              final items = [
                ('Home', Icons.local_florist_outlined, Icons.local_florist),
                ('LUX', Icons.auto_awesome_outlined, Icons.auto_awesome),
                ('Search', Icons.search_outlined, Icons.search),
                ('Orders', Icons.receipt_long_outlined, Icons.receipt_long),
                ('Profile', Icons.person_outline, Icons.person),
              ];

              final item = items[index];

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    // Update theme provider based on tapped tab
                    if (index == 1) {
                      ref.read(isLuxThemeActiveProvider.notifier).state = true;
                    } else {
                      ref.read(isLuxThemeActiveProvider.notifier).state = false;
                    }
                    context.go(_locationForIndex(index));
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isActive ? item.$3 : item.$2,
                          color: isActive ? activeColor : inactiveColor,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.$1,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: isActive ? activeColor : inactiveColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
