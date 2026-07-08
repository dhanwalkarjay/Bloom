import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../providers/theme_provider.dart';
import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';

class LuxLandingScreen extends ConsumerWidget {
  const LuxLandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsFuture = ProductRepository().getLuxProducts();

    return Scaffold(
      backgroundColor: AppColors.luxBackground,
      appBar: AppBar(
        backgroundColor: AppColors.luxBackground,
        surfaceTintColor: AppColors.luxBackground,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.luxAccent),
          onPressed: () {
            ref.read(isLuxThemeActiveProvider.notifier).state = false;
            context.go('/home');
          },
        ),
        title: Text(
          'LUX',
          style: GoogleFonts.cormorantGaramond(
            color: AppColors.luxText,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top tagline
            Text(
              'EXCLUSIVELY CURATED',
              style: GoogleFonts.dmSans(
                color: AppColors.luxAccent,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
            SizedBox(height: AppDimensions.spaceS),
            Text(
              'The Winter Collection',
              style: GoogleFonts.cormorantGaramond(
                color: AppColors.luxText,
                fontSize: 26,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Curated by Amélie Laurent',
              style: GoogleFonts.workSans(
                color: AppColors.luxText.withValues(alpha: 0.7),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 28),

            // Products list
            FutureBuilder<List<Product>>(
              future: productsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.luxAccent),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'Could not load LUX products.',
                        style: GoogleFonts.workSans(color: AppColors.luxText, fontSize: 14),
                      ),
                    ),
                  );
                }

                final products = snapshot.data ?? [];
                if (products.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'No LUX products available.',
                        style: GoogleFonts.workSans(color: AppColors.luxText, fontSize: 14),
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: products.length,
                  separatorBuilder: (_, __) => SizedBox(height: AppDimensions.space3XL),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return GestureDetector(
                      onTap: () {
                        context.goNamed('productDetail', pathParameters: {'id': product.id});
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                            child: Stack(
                              children: [
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: Image.network(
                                    product.images.isNotEmpty
                                        ? product.images.first
                                        : 'https://picsum.photos/seed/lux-noir/900/900',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 14,
                                  left: 14,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black.withValues(alpha: 0.65),
                                      borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                    child: Text(
                                      'ONLY A FEW LEFT',
                                      style: GoogleFonts.dmSans(
                                        color: AppColors.luxAccent,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.title,
                                      style: GoogleFonts.cormorantGaramond(
                                        color: AppColors.luxText,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(height: AppDimensions.spaceXS),
                                    Text(
                                      product.description,
                                      style: GoogleFonts.workSans(
                                        color: AppColors.luxText.withValues(alpha: 0.8),
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text(
                                '\$${product.price.toStringAsFixed(0)}',
                                style: GoogleFonts.dmSans(
                                  color: AppColors.luxAccent,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 48),

            // Quote Section
            Container(
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
              decoration: BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(
                    color: AppColors.luxAccent.withValues(alpha: 0.28),
                    width: 1.0,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    '"Flowers are the jewelry of a room; they should be as rare and beautiful."',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.cormorantGaramond(
                      color: AppColors.luxText,
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: AppDimensions.spaceL),
                  Text(
                    'AMÉLIE LAURENT',
                    style: GoogleFonts.dmSans(
                      color: AppColors.luxAccent,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.0,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
