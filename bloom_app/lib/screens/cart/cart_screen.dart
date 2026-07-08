import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  final TextEditingController _promoController = TextEditingController();
  int _sunriseRosesCount = 1;
  int _customBouquetCount = 1;
  bool _isLoading = true;

  final double _sunriseRosesPrice = 58.00;
  final double _customBouquetPrice = 34.50;
  final double _deliveryFee = 5.00;

  @override
  void initState() {
    super.initState();
    _simulateLoading();
  }

  void _simulateLoading() async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  double get _subtotal =>
      (_sunriseRosesCount * _sunriseRosesPrice) +
      (_customBouquetCount * _customBouquetPrice);

  double get _total => _subtotal + _deliveryFee;

  @override
  Widget build(BuildContext context) {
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
          'Shopping Cart',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Cart items
                      if (_sunriseRosesCount > 0) ...[
                        _buildCartItem(
                          title: 'Sunrise Roses',
                          subtitle: 'Standard arrangement',
                          price: _sunriseRosesPrice,
                          count: _sunriseRosesCount,
                          onCountChanged: (val) => setState(() => _sunriseRosesCount = val),
                          imageUrl: 'https://picsum.photos/seed/bloom-sunrise-roses/200/200',
                        ),
                        SizedBox(height: AppDimensions.spaceL),
                      ],
                      if (_customBouquetCount > 0) ...[
                        _buildCartItem(
                          title: 'Custom Bouquet',
                          subtitle: '12 Pink Roses + 6 White Lilies, Pink wrap',
                          price: _customBouquetPrice,
                          count: _customBouquetCount,
                          onCountChanged: (val) => setState(() => _customBouquetCount = val),
                          imageUrl: 'https://picsum.photos/seed/bloom-custom-bouquet/200/200',
                        ),
                        SizedBox(height: AppDimensions.spaceXXL),
                      ],

                      if (_sunriseRosesCount == 0 && _customBouquetCount == 0)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 60, horizontal: AppDimensions.space3XL),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 64,
                                  color: AppColors.primary.withValues(alpha: 0.4),
                                ),
                                const SizedBox(height: AppDimensions.spaceL),
                                Text(
                                  'Your cart is empty',
                                  style: GoogleFonts.cormorantGaramond(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.spaceXS),
                                Text(
                                  'Browse our fresh collections and add items to your cart!',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.workSans(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                // Promo code section
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _promoController,
                        style: GoogleFonts.workSans(fontSize: 14, color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: 'Promo code',
                          hintStyle: GoogleFonts.workSans(color: AppColors.mutedRed),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                            borderSide: const BorderSide(color: AppColors.borderDivider),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                            borderSide: const BorderSide(color: AppColors.borderDivider),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                            borderSide: const BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppDimensions.spaceM),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                        ),
                      ),
                      child: Text(
                        'APPLY',
                        style: GoogleFonts.dmSans(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppDimensions.space3XL),

                // Bill details
                Text(
                  'Order Summary',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceL),
                _buildBillRow('Subtotal', _subtotal),
                SizedBox(height: AppDimensions.spaceM),
                _buildBillRow('Delivery Fee', _deliveryFee),
                const Divider(height: 32, color: AppColors.borderDivider, thickness: 1.0),
                Row(
                  children: [
                    Text(
                      'Total',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '\$${_total.toStringAsFixed(2)}',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Sticky Bottom Checkout
          if (_sunriseRosesCount > 0 || _customBouquetCount > 0)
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
              child: ElevatedButton(
                onPressed: () => context.pushNamed('addons'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceL),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  ),
                ),
                child: Text(
                  'Proceed to Checkout',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem({
    required String title,
    required String subtitle,
    required double price,
    required int count,
    required ValueChanged<int> onCountChanged,
    required String imageUrl,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
        border: Border.all(color: AppColors.borderDivider, width: 1.0),
      ),
      padding: EdgeInsets.all(AppDimensions.spaceM),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            child: SizedBox(
              width: 80,
              height: 80,
              child: Image.network(imageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  subtitle,
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceS),
                Text(
                  '\$${price.toStringAsFixed(2)}',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 14,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (count > 0) {
                    onCountChanged(count - 1);
                  }
                },
                icon: const Icon(Icons.remove_circle_outline, color: AppColors.primary, size: 20),
              ),
              Text(
                '$count',
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              IconButton(
                onPressed: () {
                  onCountChanged(count + 1);
                },
                icon: const Icon(Icons.add_circle_outline, color: AppColors.primary, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBillRow(String label, double val) {
    return Row(
      children: [
        Text(
          label,
          style: GoogleFonts.workSans(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
        const Spacer(),
        Text(
          '\$${val.toStringAsFixed(2)}',
          style: GoogleFonts.workSans(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
