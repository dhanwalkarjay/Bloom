import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class OrderTrackingScreen extends ConsumerWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: Future.delayed(const Duration(milliseconds: 600)),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            backgroundColor: AppColors.background,
            appBar: AppBar(
              backgroundColor: AppColors.background,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go('/home');
                  }
                },
              ),
              title: Text(
                'Track Delivery',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              centerTitle: true,
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        final steps = [
          (
            title: 'Order Placed',
            description: "We've received your order",
            time: '09:15 AM',
            isCompleted: true,
            isActive: false
          ),
          (
            title: 'Confirmed',
            description: 'Seller has accepted your request',
            time: '09:22 AM',
            isCompleted: true,
            isActive: false
          ),
          (
            title: 'Preparing Your Bouquet',
            description: 'Florist is hand-picking fresh blooms',
            time: '09:45 AM',
            isCompleted: true,
            isActive: false
          ),
          (
            title: 'Out for Delivery',
            description: 'David R. is nearby with your flowers',
            time: 'JUST NOW',
            isCompleted: true,
            isActive: true
          ),
          (
            title: 'Delivered',
            description: 'Expect a knock at your door soon',
            time: '',
            isCompleted: false,
            isActive: false
          ),
        ];

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.background,
            surfaceTintColor: AppColors.background,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
              onPressed: () {
                if (context.canPop()) {
                  context.pop();
                } else {
                  context.go('/home');
                }
              },
            ),
            title: Text(
              'Track Delivery',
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
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header countdown banner
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                    border: Border.all(color: AppColors.borderDivider, width: 1.0),
                  ),
                  padding: const EdgeInsets.all(AppDimensions.spaceL),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_shipping_outlined,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spaceM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ARRIVING IN 15 MINS',
                              style: GoogleFonts.dmSans(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'On its way to you',
                              style: GoogleFonts.workSans(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Delivery Partner Profile Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                    border: Border.all(color: AppColors.borderDivider, width: 1.0),
                  ),
                  padding: const EdgeInsets.all(AppDimensions.spaceL),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage('https://picsum.photos/150/150'),
                        backgroundColor: AppColors.lightPinkBackground,
                      ),
                      const SizedBox(width: AppDimensions.spaceM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DELIVERY PARTNER',
                              style: GoogleFonts.dmSans(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.mutedPink,
                                letterSpacing: 1.0,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'David R.',
                              style: GoogleFonts.cormorantGaramond(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 4,
                              runSpacing: 2,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                const Icon(Icons.star_rate_rounded, color: Color(0xFF006A35), size: 16),
                                Text(
                                  '4.9',
                                  style: GoogleFonts.workSans(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF006A35),
                                  ),
                                ),
                                Text(
                                  '(250+ deliveries)',
                                  style: GoogleFonts.workSans(
                                    fontSize: 12,
                                    color: AppColors.mutedRed,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.phone_in_talk_rounded,
                          color: AppColors.primary,
                          size: 22,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.lightPinkBackground,
                          padding: const EdgeInsets.all(AppDimensions.spaceM),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Tracking Timeline Card
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                    border: Border.all(color: AppColors.borderDivider, width: 1.0),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: steps.length,
                    itemBuilder: (context, index) {
                      final step = steps[index];
                      final isLast = index == steps.length - 1;
                      return IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Left node timeline graphic
                            Column(
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: step.isActive
                                        ? AppColors.primary
                                        : step.isCompleted
                                            ? AppColors.secondary
                                            : Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: step.isActive
                                          ? AppColors.primary
                                          : step.isCompleted
                                              ? AppColors.secondary
                                              : const Color(0xFFD8C4C7),
                                      width: 2.0,
                                    ),
                                  ),
                                  child: step.isCompleted && !step.isActive
                                      ? const Icon(
                                          Icons.check,
                                          size: 12,
                                          color: Colors.white,
                                        )
                                      : null,
                                ),
                                if (!isLast)
                                  Expanded(
                                    child: Container(
                                      width: 2.0,
                                      color: step.isCompleted
                                          ? AppColors.secondary
                                          : const Color(0xFFD8C4C7),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            // Step description info
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 24),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            step.title,
                                            style: GoogleFonts.cormorantGaramond(
                                              fontSize: 16,
                                              fontWeight: step.isActive
                                                  ? FontWeight.bold
                                                  : FontWeight.w600,
                                              color: step.isActive
                                                  ? AppColors.primary
                                                  : AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            step.description,
                                            style: GoogleFonts.workSans(
                                              fontSize: 14,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (step.time.isNotEmpty) ...[
                                      const SizedBox(width: 12),
                                      Text(
                                        step.time,
                                        style: GoogleFonts.dmSans(
                                          fontSize: 11,
                                          fontWeight: step.isActive
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                          color: step.isActive
                                              ? AppColors.primary
                                              : AppColors.mutedRed,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
