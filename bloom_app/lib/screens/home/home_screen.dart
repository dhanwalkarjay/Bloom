import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/colors.dart';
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
    final isLuxThemeActive = ref.watch(isLuxThemeActiveProvider);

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
                            'Deliver To',
                            style: AppTextStyles.body.copyWith(
                              fontSize: 9,
                              letterSpacing: 1.4,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'New York, NY',
                                style: AppTextStyles.cardTitle.copyWith(
                                  fontSize: 12,
                                  color: const Color(0xFF2D2325),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.keyboard_arrow_down_rounded,
                                size: 22,
                                color: Colors.grey.shade700,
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
                    color: Color(0xFF5B4A4C),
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
                separatorBuilder: (_, __) => const SizedBox(width: 12),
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
                    labelStyle: AppTextStyles.body.copyWith(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF5B4A4C),
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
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
                borderRadius: BorderRadius.circular(24),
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
                        width: 220,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Spring Awakening Sale',
                              style: AppTextStyles.screenTitle.copyWith(
                                color: Colors.white,
                                fontSize: 20,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Save up to 30% on seasonal favorites',
                              style: AppTextStyles.body.copyWith(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 14,
                              ),
                              child: Text(
                                'Shop Collection',
                                style: AppTextStyles.button.copyWith(
                                  fontSize: 12,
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
                              style: AppTextStyles.body.copyWith(
                                color: AppColors.luxAccent,
                                fontSize: 9,
                                letterSpacing: 2.2,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Discover LUX —\nCurated Luxury Blooms',
                              style: AppTextStyles.screenTitle.copyWith(
                                color: Colors.white,
                                fontSize: 18,
                                height: 1.08,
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
                  return const SizedBox(height: 20);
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
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }
}
