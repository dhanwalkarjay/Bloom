import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class AddonsScreen extends ConsumerStatefulWidget {
  const AddonsScreen({super.key});

  @override
  ConsumerState<AddonsScreen> createState() => _AddonsScreenState();
}

class _AddonsScreenState extends ConsumerState<AddonsScreen> {
  final Set<String> _selectedAddons = {};

  final List<(String id, String name, double price, String category, String imageUrl)> _addons = [
    ('ad01', 'Gourmet Chocolates', 15.00, 'Popular', 'https://picsum.photos/seed/bloom-chocolates/200/200'),
    ('ad02', 'Plush Teddy Bear', 12.00, 'Popular', 'https://picsum.photos/seed/bloom-teddy/200/200'),
    ('ad03', 'Celebration Balloons', 8.00, 'Popular', 'https://picsum.photos/seed/bloom-balloons/200/200'),
    ('ad04', 'Luxury Scented Candle', 18.00, 'Lux Choice', 'https://picsum.photos/seed/bloom-candle/200/200'),
    ('ad05', 'Artisanal Greeting Card', 5.00, 'Lux Choice', 'https://picsum.photos/seed/bloom-card/200/200'),
    ('ad06', 'Mini Chocolate Cake', 20.00, 'Lux Choice', 'https://picsum.photos/seed/bloom-cake/200/200'),
    ('ad07', 'Designer Perfume', 45.00, 'Lux Choice', 'https://picsum.photos/seed/bloom-perfume/200/200'),
  ];

  void _toggleAddon(String id) {
    setState(() {
      if (_selectedAddons.contains(id)) {
        _selectedAddons.remove(id);
      } else {
        _selectedAddons.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final popularAddons = _addons.where((a) => a.$4 == 'Popular').toList();
    final luxChoiceAddons = _addons.where((a) => a.$4 == 'Lux Choice').toList();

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
          'Complete Your Gift',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => context.pushNamed('addressSelect'),
            child: Text(
              'SKIP',
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          SizedBox(width: AppDimensions.spaceS),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Add a little something extra to make your delivery unforgettable. We\'ve curated these perfect pairings for your hand-picked bouquet.',
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXXL),

                // Bundle & Save Promo Banner
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.lightGreen,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                    border: Border.all(color: AppColors.secondary, width: 0.5),
                  ),
                  padding: EdgeInsets.all(AppDimensions.spaceL),
                  child: Row(
                    children: [
                      const Icon(Icons.loyalty_rounded, color: AppColors.darkGreen, size: 24),
                      SizedBox(width: AppDimensions.spaceM),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Bundle & Save',
                              style: GoogleFonts.cormorantGaramond(
                                color: AppColors.darkGreen,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Add 3 items to save 15%',
                              style: GoogleFonts.workSans(
                                color: AppColors.secondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppDimensions.space3XL),

                // Popular Section
                Text(
                  'Popular',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                ...popularAddons.map((addon) => _buildAddonItem(addon)),
                SizedBox(height: AppDimensions.space3XL),

                // Lux Choice Section
                Text(
                  'Lux Choice',
                  style: GoogleFonts.dmSans(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                ...luxChoiceAddons.map((addon) => _buildAddonItem(addon)),
              ],
            ),
          ),
          
          // Sticky Bottom Footer Bar
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  TextButton(
                    onPressed: () => context.pushNamed('addressSelect'),
                    child: Text(
                      'SKIP',
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => context.pushNamed('addressSelect'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                      ),
                    ),
                    child: Text(
                      'CONTINUE',
                      style: GoogleFonts.dmSans(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddonItem((String id, String name, double price, String category, String imageUrl) addon) {
    final isSelected = _selectedAddons.contains(addon.$1);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.borderDivider,
          width: isSelected ? 1.8 : 1.0,
        ),
      ),
      padding: EdgeInsets.all(AppDimensions.spaceM),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusM),
            child: SizedBox(
              width: 60,
              height: 60,
              child: Image.network(addon.$5, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  addon.$2,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  '\$${addon.$3.toStringAsFixed(2)}',
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => _toggleAddon(addon.$1),
            style: ElevatedButton.styleFrom(
              backgroundColor: isSelected ? AppColors.secondary : AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              ),
              elevation: 0,
            ),
            child: Text(
              isSelected ? 'Added' : 'Add',
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
