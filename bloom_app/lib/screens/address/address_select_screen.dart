import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class AddressSelectScreen extends ConsumerStatefulWidget {
  const AddressSelectScreen({super.key});

  @override
  ConsumerState<AddressSelectScreen> createState() => _AddressSelectScreenState();
}

class _AddressSelectScreenState extends ConsumerState<AddressSelectScreen> {
  String _selectedAddressId = 'addr_1';
  bool _isLoading = true;
  final bool _isEmpty = false;

  final List<(String id, String label, String address, String contact)> _addresses = [
    ('addr_1', 'Home', '123 Maple Avenue, Apt 4B, Brooklyn, NY 11201', 'Alex Johnson, (555) 123-4567'),
    ('addr_2', 'Office', '450 Lexington Ave, Floor 12, New York, NY 10017', 'Alex Johnson, (555) 987-6543'),
  ];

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
          'Select Address',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
        centerTitle: true,
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: AppColors.primary,
          child: const Icon(Icons.add, color: Colors.white),
        ),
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
                // Search bar
                TextField(
                  style: GoogleFonts.workSans(fontSize: 14, color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search saved addresses',
                    hintStyle: GoogleFonts.workSans(color: const Color(0xFF6B7280)),
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF6B7280)),
                    filled: true,
                    fillColor: Colors.white,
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
                const SizedBox(height: 28),

                // Subtitle promo text
                Text(
                  'Add a new location to spread joy',
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.darkGreen,
                  ),
                ),
                SizedBox(height: AppDimensions.spaceXS),
                Text(
                  'We deliver fresh blooms across all boroughs.',
                  style: GoogleFonts.workSans(
                    fontSize: 14,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 28),

                if (_isEmpty)
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: AppDimensions.space3XL),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.location_off_outlined,
                            size: 64,
                            color: AppColors.primary.withValues(alpha: 0.4),
                          ),
                          const SizedBox(height: AppDimensions.spaceL),
                          Text(
                            'No saved addresses',
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppDimensions.spaceXS),
                          Text(
                            'Please add a new delivery address to proceed.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.workSans(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  // Saved Addresses Section Header
                  Text(
                    'SAVED ADDRESSES',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textSecondary,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Address List
                  ..._addresses.map((addr) {
                    final isSelected = _selectedAddressId == addr.$1;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedAddressId = addr.$1),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                          border: Border.all(
                            color: isSelected ? AppColors.primary : AppColors.borderDivider,
                            width: isSelected ? 1.8 : 1.0,
                          ),
                        ),
                        padding: EdgeInsets.all(AppDimensions.spaceL),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              addr.$2 == 'Home' ? Icons.home_outlined : Icons.work_outline,
                              color: isSelected ? AppColors.primary : AppColors.textSecondary,
                              size: 24,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    addr.$2,
                                    style: GoogleFonts.cormorantGaramond(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    addr.$3,
                                    style: GoogleFonts.workSans(
                                      fontSize: 14,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    addr.$4,
                                    style: GoogleFonts.workSans(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Radio<String>(
                              value: addr.$1,
                              groupValue: _selectedAddressId,
                              activeColor: AppColors.primary,
                              onChanged: (val) {
                                if (val != null) setState(() => _selectedAddressId = val);
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ],
            ),
          ),
          
          // Sticky Bottom CTA
          if (!_isEmpty)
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
                onPressed: () => context.pushNamed('deliverySlot'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: AppDimensions.spaceL),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusL),
                  ),
                ),
                child: Text(
                  'Use this Address',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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
