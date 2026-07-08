import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/colors.dart';

class CustomBottomNavBar extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: List.generate(5, (index) {
              final isActive = currentIndex == index;
              final isLuxTab = index == 1;
              final activeColor = isLuxTab
                  ? AppColors.luxAccent
                  : AppColors.primary;
              final inactiveColor = isLuxTab
                  ? AppColors.luxAccent
                  : Colors.grey.shade500;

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
                  onTap: () => context.go(_locationForIndex(index)),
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
