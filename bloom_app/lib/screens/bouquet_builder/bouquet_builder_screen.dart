import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class BouquetBuilderScreen extends ConsumerStatefulWidget {
  const BouquetBuilderScreen({super.key});

  @override
  ConsumerState<BouquetBuilderScreen> createState() => _BouquetBuilderScreenState();
}

class _BouquetBuilderScreenState extends ConsumerState<BouquetBuilderScreen> {
  int _pinkRosesCount = 12;
  int _whiteLiliesCount = 0;
  int _sunflowersCount = 0;

  static const double _pinkRosePrice = 2.50;
  static const double _whiteLilyPrice = 4.00;
  static const double _sunflowerPrice = 3.50;

  String _selectedWrap = 'Pink Wrap';
  String _selectedRibbon = 'Satin Red';
  bool _addCard = false;
  final TextEditingController _cardMessageController = TextEditingController();

  final List<String> _wraps = ['Pink Wrap', 'Eco Paper', 'Golden Mesh', 'Clear Cello'];
  final List<String> _ribbons = ['Satin Red', 'Gold Glitter', 'Blush Pink', 'Natural Jute'];

  @override
  void dispose() {
    _cardMessageController.dispose();
    super.dispose();
  }

  double get _estimatedTotal {
    double total = (_pinkRosesCount * _pinkRosePrice) +
        (_whiteLiliesCount * _whiteLilyPrice) +
        (_sunflowersCount * _sunflowerPrice);
    if (_addCard) total += 2.00; // Flat price for card
    return total;
  }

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
          'Custom Builder',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded, color: AppColors.primary),
            onPressed: () {},
          ),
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
                // Live Preview Container
                Text(
                  'Live Preview',
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXXL),
                    border: Border.all(color: AppColors.borderDivider, width: 1.5),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Preview graphics (simple circles and stack representing bouquet)
                      if (_pinkRosesCount == 0 && _whiteLiliesCount == 0 && _sunflowersCount == 0)
                        Text(
                          'Add flowers to start building your bouquet',
                          style: GoogleFonts.workSans(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        )
                      else ...[
                        // Dynamic preview circles
                        Positioned(
                          bottom: 20,
                          child: Icon(
                            Icons.eco_outlined,
                            size: 80,
                            color: Colors.green.withValues(alpha: 0.3),
                          ),
                        ),
                        // Render roses
                        ...List.generate(_pinkRosesCount.clamp(0, 15), (index) {
                          return Positioned(
                            top: 40 + (index % 3) * 12.0,
                            left: 100 + (index * 12.0) % 180,
                            child: const Icon(
                              Icons.circle,
                              color: Color(0xFFFFAEC9),
                              size: 28,
                            ),
                          );
                        }),
                        // Render lilies
                        ...List.generate(_whiteLiliesCount.clamp(0, 10), (index) {
                          return Positioned(
                            top: 60 + (index % 2) * 15.0,
                            left: 120 + (index * 15.0) % 150,
                            child: const Icon(
                              Icons.circle,
                              color: Colors.white,
                              size: 34,
                            ),
                          );
                        }),
                        // Render sunflowers
                        ...List.generate(_sunflowersCount.clamp(0, 8), (index) {
                          return Positioned(
                            top: 30 + (index % 2) * 20.0,
                            left: 80 + (index * 20.0) % 200,
                            child: const Icon(
                              Icons.circle,
                              color: Color(0xFFFFD700),
                              size: 38,
                            ),
                          );
                        }),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 28),

                // Choose Flowers Section
                Text(
                  'Choose Flowers',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 14),
                _buildFlowerItem('Pink Roses', _pinkRosePrice, _pinkRosesCount, (val) {
                  setState(() => _pinkRosesCount = val);
                }),
                SizedBox(height: AppDimensions.spaceM),
                _buildFlowerItem('White Lilies', _whiteLilyPrice, _whiteLiliesCount, (val) {
                  setState(() => _whiteLiliesCount = val);
                }),
                SizedBox(height: AppDimensions.spaceM),
                _buildFlowerItem('Sunflowers', _sunflowerPrice, _sunflowersCount, (val) {
                  setState(() => _sunflowersCount = val);
                }),
                SizedBox(height: AppDimensions.spaceXXL),

                // Choose Wrap Section
                Text(
                  'Choose Wrap',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceM),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _wraps.map((wrap) {
                    final isSelected = _selectedWrap == wrap;
                    return ChoiceChip(
                      label: Text(wrap),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedWrap = wrap);
                      },
                      selectedColor: AppColors.primary,
                      labelStyle: GoogleFonts.workSans(
                        color: isSelected ? Colors.white : AppColors.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                      backgroundColor: Colors.white,
                    );
                  }).toList(),
                ),
                SizedBox(height: AppDimensions.spaceXXL),

                // Choose Ribbon Section
                Text(
                  'Choose Ribbon',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceM),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: _ribbons.map((ribbon) {
                    final isSelected = _selectedRibbon == ribbon;
                    return ChoiceChip(
                      label: Text(ribbon),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedRibbon = ribbon);
                      },
                      selectedColor: AppColors.primary,
                      labelStyle: GoogleFonts.workSans(
                        color: isSelected ? Colors.white : AppColors.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                      backgroundColor: Colors.white,
                    );
                  }).toList(),
                ),
                SizedBox(height: AppDimensions.spaceXXL),

                // Message Card Section
                Row(
                  children: [
                    Text(
                      'Add a Message Card',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const Spacer(),
                    Switch(
                      value: _addCard,
                      activeColor: AppColors.primary,
                      onChanged: (val) => setState(() => _addCard = val),
                    ),
                  ],
                ),
                if (_addCard) ...[
                  SizedBox(height: AppDimensions.spaceM),
                  TextField(
                    controller: _cardMessageController,
                    maxLines: 3,
                    style: GoogleFonts.workSans(fontSize: 14, color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      hintText: 'Write your message card text here...',
                      hintStyle: GoogleFonts.workSans(color: Colors.grey.shade400),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                        borderSide: const BorderSide(color: AppColors.borderDivider),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Sticky Bottom Bar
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
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Estimated Total',
                        style: GoogleFonts.workSans(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '\$${_estimatedTotal.toStringAsFixed(2)}',
                        style: GoogleFonts.workSans(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Custom bouquet added to cart!'),
                        ),
                      );
                      context.push('/cart');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                      ),
                    ),
                    child: Text(
                      'Add to Cart',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 14,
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

  Widget _buildFlowerItem(String name, double price, int count, ValueChanged<int> onChanged) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderDivider, width: 1.0),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '\$${price.toStringAsFixed(2)} / stem',
                style: GoogleFonts.workSans(
                  fontSize: 14,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (count > 0) {
                    onChanged(count - 1);
                  }
                },
                icon: const Icon(Icons.remove_circle_outline, color: AppColors.primary),
              ),
              SizedBox(
                width: 24,
                child: Text(
                  '$count',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  onChanged(count + 1);
                },
                icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
