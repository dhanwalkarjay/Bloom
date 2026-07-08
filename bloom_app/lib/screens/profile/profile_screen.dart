import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsList = [
      ('Saved Addresses', Icons.location_on_outlined, null, () => context.pushNamed('addressSelect')),
      ('Payment Methods', Icons.payment_rounded, null, () => context.pushNamed('payment')),
      ('Language', Icons.language_rounded, 'English', () {}),
      ('Currency', Icons.monetization_on_outlined, 'USD', () {}),
      ('Notifications', Icons.notifications_none_rounded, null, () {}),
      ('Order History', Icons.receipt_long_outlined, null, () => context.pushNamed('orderHistory')),
      ('Help & Support', Icons.support_agent_rounded, null, () => context.pushNamed('support')),
      ('Florist Dashboard', Icons.dashboard_outlined, null, () => context.pushNamed('floristDashboard')),
      ('Admin Console', Icons.admin_panel_settings_outlined, null, () => context.pushNamed('adminDashboard')),
      ('Logout', Icons.logout_rounded, null, () {
        // Handle logout
        context.go('/splash');
      }),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF0F0),
        surfaceTintColor: const Color(0xFFFFF0F0),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'Bloom',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // User Avatar & Name
            SizedBox(height: AppDimensions.spaceL),
            const CircleAvatar(
              radius: 48,
              backgroundImage: NetworkImage('https://picsum.photos/200/200'),
              backgroundColor: Colors.white,
            ),
            SizedBox(height: AppDimensions.spaceL),
            Text(
              'Sarah Jenkins',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: AppDimensions.spaceXS),
            Text(
              'sarah.j@example.com',
              style: GoogleFonts.workSans(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: AppDimensions.space3XL),

            // Settings options
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                border: Border.all(color: const Color(0xFFF9D6DA), width: 1.0),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: settingsList.length,
                separatorBuilder: (context, index) => const Divider(
                  height: 1,
                  indent: 56,
                  endIndent: 16,
                  color: Color(0xFFF9D6DA),
                ),
                itemBuilder: (context, index) {
                  final setting = settingsList[index];
                  final isLogout = setting.$1 == 'Logout';
                  return Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: Icon(
                        setting.$2,
                        color: isLogout ? const Color(0xFFBA1A1A) : AppColors.primary,
                      ),
                      title: Text(
                        setting.$1,
                        style: GoogleFonts.workSans(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isLogout ? const Color(0xFFBA1A1A) : AppColors.textPrimary,
                        ),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (setting.$3 != null)
                            Text(
                              setting.$3!,
                              style: GoogleFonts.workSans(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          SizedBox(width: AppDimensions.spaceXS),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: AppColors.mutedRed,
                          ),
                        ],
                      ),
                      onTap: setting.$4,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 36),

            // Version footer
            Text(
              'Version 2.4.1 (2024)',
              style: GoogleFonts.dmSans(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: AppDimensions.space3XL),
          ],
        ),
      ),
    );
  }
}
