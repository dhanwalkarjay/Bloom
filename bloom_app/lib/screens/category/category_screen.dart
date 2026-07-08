import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../data/repositories/product_repository.dart';
import '../../models/product_model.dart';
import '../../widgets/common/product_card.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key, this.occasion});

  final String? occasion;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  static const _budgetMin = 25.0;
  static const _budgetMax = 600.0;
  static const _colors = ['Red', 'Pink', 'White', 'Yellow', 'Mixed'];
  static const _flowerTypes = [
    'Bouquets',
    'Orchids',
    'Box Arrangements',
    'Posies',
    'Designer Arrangements',
  ];
  static const _deliverySpeeds = ['Today', 'Tomorrow', 'Scheduled'];

  final ProductRepository _repository = ProductRepository();
  late Future<List<Product>> _productsFuture;

  double _maxBudget = _budgetMax;
  String? _selectedColor;
  final Set<String> _selectedFlowerTypes = {};
  String _deliverySpeed = _deliverySpeeds.first;

  String? get _occasion {
    final value = widget.occasion?.trim();
    return value == null || value.isEmpty ? null : value;
  }

  String get _title {
    final occasion = _occasion;
    if (occasion == null) {
      return 'All Flowers';
    }
    return '$occasion Flowers';
  }

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  @override
  void didUpdateWidget(covariant CategoryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.occasion != widget.occasion) {
      _loadProducts();
    }
  }

  void _loadProducts() {
    _productsFuture = _repository.filterProducts(
      occasion: _occasion,
      color: _selectedColor,
      maxBudget: _maxBudget,
    );
  }

  void _refreshProducts() {
    setState(_loadProducts);
  }

  List<Product> _applyLocalFilters(List<Product> products) {
    if (_selectedFlowerTypes.isEmpty) {
      return products;
    }
    return products
        .where((product) => _selectedFlowerTypes.contains(product.category))
        .toList();
  }

  Future<void> _openFilterSheet() async {
    var sheetBudget = _maxBudget;
    var sheetColor = _selectedColor;
    final sheetFlowerTypes = Set<String>.from(_selectedFlowerTypes);
    var sheetDeliverySpeed = _deliverySpeed;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  14,
                  20,
                  20 + MediaQuery.of(context).viewInsets.bottom,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 42,
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6D6D9),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text(
                            'Filters',
                            style: GoogleFonts.cormorantGaramond(fontSize: 20),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () {
                              setSheetState(() {
                                sheetBudget = _budgetMax;
                                sheetColor = null;
                                sheetFlowerTypes.clear();
                                sheetDeliverySpeed = _deliverySpeeds.first;
                              });
                            },
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text('Budget', style: AppTextStyles.sectionTitle),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Text(
                            '\$${_budgetMin.toStringAsFixed(0)}',
                            style: AppTextStyles.body,
                          ),
                          const Spacer(),
                          Text(
                            'Up to \$${sheetBudget.toStringAsFixed(0)}',
                            style: GoogleFonts.cormorantGaramond(
                              fontWeight: FontWeight.w500,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: sheetBudget,
                        min: _budgetMin,
                        max: _budgetMax,
                        divisions: 23,
                        activeColor: AppColors.primary,
                        inactiveColor: const Color(0xFFF2D8DD),
                        onChanged: (value) {
                          setSheetState(() => sheetBudget = value);
                        },
                      ),
                      const SizedBox(height: 18),
                      Text('Color', style: AppTextStyles.sectionTitle),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: _colors.map((color) {
                          final selected = sheetColor == color;
                          return InkWell(
                            borderRadius: BorderRadius.circular(999),
                            onTap: () {
                              setSheetState(() {
                                sheetColor = selected ? null : color;
                              });
                            },
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _swatchColor(color),
                                border: Border.all(
                                  width: selected ? 3 : 1,
                                  color: selected
                                      ? AppColors.primary
                                      : const Color(0xFFE6D6D9),
                                ),
                              ),
                              child: selected
                                  ? const Icon(
                                      Icons.check,
                                      color: Colors.white,
                                      size: 20,
                                    )
                                  : null,
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 22),
                      Text('Flower Type', style: AppTextStyles.sectionTitle),
                      const SizedBox(height: 8),
                      ..._flowerTypes.map((type) {
                        return CheckboxListTile(
                          value: sheetFlowerTypes.contains(type),
                          onChanged: (selected) {
                            setSheetState(() {
                              if (selected ?? false) {
                                sheetFlowerTypes.add(type);
                              } else {
                                sheetFlowerTypes.remove(type);
                              }
                            });
                          },
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          activeColor: AppColors.primary,
                          title: Text(type, style: AppTextStyles.body),
                        );
                      }),
                      const SizedBox(height: 12),
                      Text('Delivery Speed', style: AppTextStyles.sectionTitle),
                      const SizedBox(height: 8),
                      RadioGroup<String>(
                        groupValue: sheetDeliverySpeed,
                        onChanged: (value) {
                          if (value != null) {
                            setSheetState(() => sheetDeliverySpeed = value);
                          }
                        },
                        child: Column(
                          children: _deliverySpeeds.map((speed) {
                            return RadioListTile<String>(
                              value: speed,
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              activeColor: AppColors.primary,
                              title: Text(speed, style: AppTextStyles.body),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            setState(() {
                              _maxBudget = sheetBudget;
                              _selectedColor = sheetColor;
                              _selectedFlowerTypes
                                ..clear()
                                ..addAll(sheetFlowerTypes);
                              _deliverySpeed = sheetDeliverySpeed;
                              _loadProducts();
                            });
                            Navigator.of(context).pop();
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: Text(
                            'Apply Filters',
                            style: AppTextStyles.button,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Color _swatchColor(String color) {
    switch (color) {
      case 'Red':
        return const Color(0xFFB9314F);
      case 'Pink':
        return const Color(0xFFEAB6C2);
      case 'White':
        return const Color(0xFFF8F5EF);
      case 'Yellow':
        return const Color(0xFFF2C94C);
      case 'Mixed':
      default:
        return const Color(0xFF9EC7B4);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: true,
            elevation: 0,
            toolbarHeight: 82,
            backgroundColor: AppColors.background,
            surfaceTintColor: AppColors.background,
            titleSpacing: 0,
            leadingWidth: 58,
            leading: IconButton(
              onPressed: () {
                if (Navigator.of(context).canPop()) {
                  context.pop();
                } else {
                  context.go('/home');
                }
              },
              icon: const Icon(
                Icons.arrow_back_rounded,
                color: AppColors.primary,
                size: 25,
              ),
            ),
            title: Text(
              _title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.screenTitle.copyWith(
                fontSize: 17,
                color: const Color(0xFF2F2427),
              ),
            ),
            actions: [
              IconButton(
                tooltip: 'Filters',
                onPressed: _openFilterSheet,
                icon: const Icon(
                  Icons.tune_rounded,
                  color: AppColors.primary,
                  size: 25,
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _QuickFiltersHeaderDelegate(
              onChipTap: _openFilterSheet,
              budgetLabel: _maxBudget < _budgetMax
                  ? 'Budget \$${_maxBudget.toStringAsFixed(0)}'
                  : 'Budget',
              colorLabel: _selectedColor ?? 'Color',
              flowerTypeLabel: _selectedFlowerTypes.isEmpty
                  ? 'Flower Type'
                  : '${_selectedFlowerTypes.length} Types',
              deliveryLabel: _deliverySpeed == _deliverySpeeds.first
                  ? 'Delivery Speed'
                  : _deliverySpeed,
            ),
          ),
          FutureBuilder<List<Product>>(
            future: _productsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                );
              }

              if (snapshot.hasError) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      'Could not load flowers.',
                      style: AppTextStyles.body.copyWith(color: Colors.grey),
                    ),
                  ),
                );
              }

              final products = _applyLocalFilters(snapshot.data ?? const []);
              if (products.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Text(
                        'No arrangements match these filters.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.cormorantGaramond(
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 14,
                    mainAxisExtent: 304,
                  ),
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final product = products[index];
                    return ProductCard(
                      product: product,
                      fullWidth: true,
                      onWishlistTap: () {},
                      onTap: () {
                        context.goNamed(
                          'productDetail',
                          pathParameters: {'id': product.id},
                        );
                      },
                    );
                  }, childCount: products.length),
                ),
              );
            },
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 34),
              child: OutlinedButton(
                onPressed: _refreshProducts,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.28),
                    width: 1.4,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  'Load More Arrangements',
                  style: AppTextStyles.button.copyWith(
                    color: AppColors.primary,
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
}

class _QuickFiltersHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _QuickFiltersHeaderDelegate({
    required this.onChipTap,
    required this.budgetLabel,
    required this.colorLabel,
    required this.flowerTypeLabel,
    required this.deliveryLabel,
  });

  final VoidCallback onChipTap;
  final String budgetLabel;
  final String colorLabel;
  final String flowerTypeLabel;
  final String deliveryLabel;

  @override
  double get minExtent => 78;

  @override
  double get maxExtent => 78;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Material(
      color: AppColors.background,
      elevation: overlapsContent ? 1 : 0,
      child: SizedBox(
        height: maxExtent,
        child: ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          separatorBuilder: (_, _) => const SizedBox(width: 12),
          itemBuilder: (context, index) {
            final labels = [
              budgetLabel,
              colorLabel,
              flowerTypeLabel,
              deliveryLabel,
            ];
            return _FilterChipButton(
              label: labels[index],
              selected:
                  index == 0 && budgetLabel != 'Budget' ||
                  index == 1 && colorLabel != 'Color' ||
                  index == 2 && flowerTypeLabel != 'Flower Type' ||
                  index == 3 && deliveryLabel != 'Delivery Speed',
              onTap: onChipTap,
            );
          },
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _QuickFiltersHeaderDelegate oldDelegate) {
    return budgetLabel != oldDelegate.budgetLabel ||
        colorLabel != oldDelegate.colorLabel ||
        flowerTypeLabel != oldDelegate.flowerTypeLabel ||
        deliveryLabel != oldDelegate.deliveryLabel;
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minWidth: 118),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFB9F0C8) : const Color(0xFFFFE9ED),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.cormorantGaramond(
                  color: selected
                      ? const Color(0xFF40714E)
                      : const Color(0xFF614C51),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                  fontSize: 9,
                ),
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: selected
                  ? const Color(0xFF40714E)
                  : const Color(0xFF614C51),
            ),
          ],
        ),
      ),
    );
  }
}
