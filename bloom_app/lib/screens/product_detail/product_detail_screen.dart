import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  final ProductRepository _repository = ProductRepository();
  late Future<Product> _productFuture;
  int _quantity = 1;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _productFuture = _repository.getProductById(widget.id).catchError((_) {
      // Fallback fallback to Sunrise Roses if id doesn't match a real product
      return Product(
        id: 'p001',
        title: 'Sunrise Roses',
        description: 'A radiant collection of premium roses in warm sunrise hues, perfect for brightening any space and celebrating new beginnings.',
        category: 'Bouquets',
        occasionTags: const ['Birthday', 'Anniversary', 'Just Because'],
        colorTags: const ['Mixed'],
        price: 58.0,
        currency: 'USD',
        isLux: false,
        images: const ['https://picsum.photos/seed/bloom-sunrise-roses/800/800'],
        stockCount: 15,
        rating: 4.8,
        reviewCount: 124,
        isBestseller: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product>(
      future: _productFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return Scaffold(
            appBar: AppBar(leading: const BackButton()),
            body: const Center(child: Text('Product not found')),
          );
        }

        final product = snapshot.data!;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    expandedHeight: 380,
                    leading: IconButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go('/home');
                        }
                      },
                      icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    ),
                    backgroundColor: AppColors.background,
                    surfaceTintColor: AppColors.background,
                    flexibleSpace: FlexibleSpaceBar(
                      background: Image.network(
                        product.images.isNotEmpty
                            ? product.images.first
                            : 'https://picsum.photos/seed/bloom-sunrise-roses/800/800',
                        fit: BoxFit.cover,
                      ),
                    ),
                    actions: [
                      IconButton(
                        onPressed: () => context.push('/cart'),
                        icon: const Icon(
                          Icons.shopping_bag_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() => _isFavorite = !_isFavorite);
                        },
                        icon: Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceS),
                    ],
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 100),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Bloom',
                                style: GoogleFonts.cormorantGaramond(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              const Spacer(),
                              if (product.isBestseller)
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.lightPink,
                                    borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  child: Text(
                                    'BESTSELLER',
                                    style: GoogleFonts.dmSans(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: AppDimensions.spaceM),
                          Text(
                            product.title,
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: GoogleFonts.cormorantGaramond(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                              const Spacer(),
                              GestureDetector(
                                onTap: () => context.pushNamed('reviews'),
                                child: MouseRegion(
                                  cursor: SystemMouseCursors.click,
                                  child: Row(
                                    children: [
                                      const Icon(Icons.star, size: 18, color: Colors.amber),
                                      SizedBox(width: AppDimensions.spaceXS),
                                      Text(
                                        product.rating.toStringAsFixed(1),
                                        style: GoogleFonts.workSans(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      SizedBox(width: AppDimensions.spaceXS),
                                      Text(
                                        '(${product.reviewCount} reviews)',
                                        style: GoogleFonts.workSans(
                                          fontSize: 14,
                                          color: AppColors.textSecondary,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 22),
                          Text(
                            product.description,
                            style: GoogleFonts.workSans(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                          SizedBox(height: AppDimensions.spaceL),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: product.occasionTags.map((occasion) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: AppColors.lightGreen,
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusS),
                                  border: Border.all(color: AppColors.secondary, width: 0.5),
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                child: Text(
                                  occasion,
                                  style: GoogleFonts.dmSans(
                                    color: AppColors.secondary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 28),
                          
                          // Customize Action Link
                          InkWell(
                            onTap: () => context.pushNamed('bouquetBuilder'),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Customize this bouquet',
                                  style: GoogleFonts.workSans(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 16,
                                  color: AppColors.primary,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 28),
                          
                          // Delivery Options Section
                          Text(
                            'DELIVERY OPTIONS',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textSecondary,
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(height: AppDimensions.spaceM),
                          Wrap(
                            spacing: 16,
                            runSpacing: 10,
                            children: [
                              _buildDeliveryOptionIcon(Icons.today, 'Same Day'),
                              _buildDeliveryOptionIcon(Icons.calendar_month, 'Scheduled'),
                              _buildDeliveryOptionIcon(Icons.nights_stay, 'Midnight'),
                            ],
                          ),
                          SizedBox(height: AppDimensions.space3XL),
                          
                          // Freshly Picked Banner
                          Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.lightPink,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                              border: Border.all(color: const Color(0xFFF9D6DA), width: 1.0),
                            ),
                            padding: EdgeInsets.all(AppDimensions.spaceL),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.spa_rounded, color: AppColors.primary, size: 24),
                                SizedBox(width: AppDimensions.spaceM),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Freshly Picked',
                                        style: GoogleFonts.cormorantGaramond(
                                          color: AppColors.primary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: AppDimensions.spaceXS),
                                      Text(
                                        'Arrives in our signature eco-friendly Bloom wrap.',
                                        style: GoogleFonts.workSans(
                                          color: const Color(0xFF8B1433),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              
              // Sticky Bottom Purchase Bar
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
                      // Quantity Selector
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.lightPinkBackground,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (_quantity > 1) {
                                  setState(() => _quantity--);
                                }
                              },
                              icon: const Icon(Icons.remove, size: 18, color: AppColors.primary),
                            ),
                            Text(
                              '$_quantity',
                              style: GoogleFonts.workSans(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() => _quantity++);
                              },
                              icon: const Icon(Icons.add, size: 18, color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: AppDimensions.spaceL),
                      // Add to Cart Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            // Add item to cart provider
                            // For mock demo:
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.title} added to cart!'),
                                duration: const Duration(milliseconds: 1500),
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                ),
                                action: SnackBarAction(
                                  label: 'Go to Cart',
                                  textColor: Colors.white,
                                  onPressed: () => context.push('/cart'),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceL),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                            ),
                          ),
                          child: Text(
                            'Add to Cart',
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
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
      },
    );
  }

  Widget _buildDeliveryOptionIcon(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 6),
        Text(
          title,
          style: GoogleFonts.workSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
