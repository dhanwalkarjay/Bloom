import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../core/constants/text_styles.dart';
import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/common/product_card.dart';
import '../../widgets/common/section_header.dart';

final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepository();
});

final bestsellersProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getBestsellers();
});

final newArrivalsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  final all = await repository.getAllProducts();
  // Return first few non-lux products as new arrivals
  return all.where((product) => !product.isLux).take(3).toList();
});

final seasonalFavoritesProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  final all = await repository.getAllProducts();
  // Return another slice of non-lux products
  return all.where((product) => !product.isLux).skip(3).take(3).toList();
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const List<String> _occasions = [
    'Birthday',
    'Anniversary',
    'Sympathy',
    'Congratulations',
    'Just Because',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bestsellersAsync = ref.watch(bestsellersProvider);
    final newArrivalsAsync = ref.watch(newArrivalsProvider);
    final seasonalFavoritesAsync = ref.watch(seasonalFavoritesProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            elevation: 0,
            backgroundColor: AppColors.background,
            surfaceTintColor: AppColors.background,
            toolbarHeight: 78,
            automaticallyImplyLeading: false,
            titleSpacing: 16,
            title: Row(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 22,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 6),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'DELIVER TO',
                            style: GoogleFonts.dmSans(
                              fontSize: 10,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textSecondary,
                              letterSpacing: 1.5,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'New York, NY',
                                style: GoogleFonts.cormorantGaramond(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              SizedBox(width: AppDimensions.spaceXS),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 22,
                                color: AppColors.textSecondary,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    size: 28,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 62,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                scrollDirection: Axis.horizontal,
                itemCount: _occasions.length,
                separatorBuilder: (_, __) => SizedBox(width: AppDimensions.spaceM),
                itemBuilder: (context, index) {
                  final occasion = _occasions[index];
                  final isSelected = occasion == 'Birthday';
                  return ChoiceChip(
                    label: Text(occasion),
                    selected: isSelected,
                    onSelected: (_) {
                      context.goNamed(
                        'category',
                        queryParameters: {'occasion': occasion},
                      );
                    },
                    labelStyle: GoogleFonts.workSans(
                      color: isSelected
                          ? Colors.white
                          : AppColors.textSecondary,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      fontSize: 14,
                    ),
                    selectedColor: AppColors.primary,
                    backgroundColor: const Color(0xFFF7E5E7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(999),
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primary
                            : const Color(0xFFF0D7DA),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                  );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                child: Stack(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.86,
                      child: Image.network(
                        'https://picsum.photos/seed/bloom-home-hero/1200/800',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      height: 220,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            const Color(0xFF221A1B).withValues(alpha: 0.42),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      bottom: 22,
                      child: SizedBox(
                        width: 260,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Spring Awakening Sale',
                              style: GoogleFonts.cormorantGaramond(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Save up to 30% on seasonal favorites',
                              style: GoogleFonts.workSans(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 14,
                              ),
                              child: Text(
                                'Shop Collection',
                                style: GoogleFonts.workSans(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
              child: GestureDetector(
                onTap: () {
                  ref.read(isLuxThemeActiveProvider.notifier).state = true;
                  context.goNamed('luxLanding');
                },
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.10),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'CURATED LUXURY',
                              style: GoogleFonts.dmSans(
                                color: AppColors.luxAccent,
                                fontSize: 10,
                                letterSpacing: 2.2,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            SizedBox(height: AppDimensions.spaceS),
                            Text(
                              'Discover LUX — Premium Blooms',
                              style: GoogleFonts.cormorantGaramond(
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.luxAccent,
                            width: 1.4,
                          ),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.luxAccent,
                          size: 28,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // New Arrivals Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: SectionHeader(
                      title: 'New Arrivals',
                      onSeeAllTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: newArrivalsAsync.when(
              data: (products) {
                if (products.isEmpty) return const SizedBox(height: 10);
                return SizedBox(
                  height: 310,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        onTap: () {
                          context.goNamed(
                            'productDetail',
                            pathParameters: {'id': product.id},
                          );
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const SizedBox(
                height: 200,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, stack) => SizedBox(height: AppDimensions.spaceXL),
            ),
          ),

          // Seasonal Favorites Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: SectionHeader(
                      title: 'Seasonal Favorites',
                      onSeeAllTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: seasonalFavoritesAsync.when(
              data: (products) {
                if (products.isEmpty) return const SizedBox(height: 10);
                return SizedBox(
                  height: 310,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        onTap: () {
                          context.goNamed(
                            'productDetail',
                            pathParameters: {'id': product.id},
                          );
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const SizedBox(
                height: 200,
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, stack) => SizedBox(height: AppDimensions.spaceXL),
            ),
          ),

          // Bestsellers Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 26, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: SectionHeader(
                      title: 'Bestsellers',
                      onSeeAllTap: () {},
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: bestsellersAsync.when(
              data: (products) {
                if (products.isEmpty) {
                  return SizedBox(height: AppDimensions.spaceXL);
                }
                return SizedBox(
                  height: 310,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: products.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      final product = products[index];
                      return ProductCard(
                        product: product,
                        onTap: () {
                          context.goNamed(
                            'productDetail',
                            pathParameters: {'id': product.id},
                          );
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, stackTrace) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                child: Text(
                  'Could not load bestsellers.',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppDimensions.space4XL)),
        ],
      ),
    );
  }
}
