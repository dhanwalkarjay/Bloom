import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';
import '../../widgets/common/primary_button.dart';

/// Splash / onboarding screen.
///
/// FIXES IN THIS VERSION:
/// 1. Uses your own logo image (assets/images/bloom_logo.png) instead of a
///    text logo, with a safe errorBuilder fallback so a missing/misregistered
///    asset shows a placeholder instead of crashing the whole screen.
/// 2. The background image also has an errorBuilder fallback (a soft
///    gradient) for the same reason — you'll see the fallback until the
///    asset is registered correctly (see pubspec.yaml notes below).
/// 3. Fixes the "SliverGeometry ... layoutExtent exceeds paintExtent" crash:
///    the SliverPersistentHeader delegate now wraps its content in
///    SizedBox.expand(), which forces it to exactly match the extent the
///    sliver framework gives it on every frame. The previous version
///    returned a loosely-sized Container, which is what triggered the
///    geometry assertion.
///
/// REQUIRED SETUP (do this once):
///   1. Put your files at:
///        assets/images/BG_screen.png
///        assets/images/bloom_logo.png
///   2. In pubspec.yaml, under `flutter:`, add:
///        assets:
///          - assets/images/
///   3. Run `flutter pub get`.
///   4. FULLY STOP the running app and run `flutter run` again — asset
///      changes need a full restart, not hot reload/restart.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const List<String> _countries = <String>[
    'United States (USA)',
    'Canada',
    'United Kingdom',
    'Australia',
  ];

  static const List<String> _languages = <String>[
    'English (US)',
    'English (UK)',
    'French',
    'Spanish',
  ];

  String _selectedCountry = _countries.first;
  String _selectedLanguage = _languages.first;

  static const double _headerMaxExtent = 260;
  static const double _headerMinExtent = 96;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ---------- FIXED BACKGROUND (never scrolls, never blurred) ----------
          Positioned.fill(
            child: Image.asset(
              'assets/images/BG_screen.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Safe fallback so a missing asset never crashes the screen.
                return DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.primary.withValues(alpha: 0.12),
                        AppColors.background,
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Soft scrim (plain gradient, no BackdropFilter) so text stays
          // readable over the image at any scroll position.
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.35),
                    Colors.white.withValues(alpha: 0.55),
                  ],
                ),
              ),
            ),
          ),

          // ---------- SCROLLABLE CONTENT ----------
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _CollapsingLogoHeaderDelegate(
                    maxExtent: _headerMaxExtent,
                    minExtent: _headerMinExtent,
                  ),
                ),
                SliverToBoxAdapter(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 20,
                          offset: Offset(0, -4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 48,
                            height: 4,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0DCDD),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceXXL),
                        Text(
                          'Welcome to Bloom',
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 26,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: AppDimensions.spaceS),
                        Text(
                          "Let's personalize your floral experience.",
                          style: GoogleFonts.workSans(
                            fontSize: 14,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 28),
                        _DropdownField(
                          label: 'Select Country',
                          value: _selectedCountry,
                          icon: Icons.public_rounded,
                          items: _countries,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _selectedCountry = value);
                          },
                        ),
                        const SizedBox(height: 18),
                        _DropdownField(
                          label: 'Preferred Language',
                          value: _selectedLanguage,
                          icon: Icons.language_rounded,
                          items: _languages,
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _selectedLanguage = value);
                          },
                        ),
                        const SizedBox(height: 28),
                        PrimaryButton(
                          label: 'Continue',
                          onPressed: () => context.goNamed('login'),
                        ),
                        SizedBox(height: AppDimensions.spaceL),
                        Center(
                          child: Text.rich(
                            TextSpan(
                              text: 'By continuing, you agree to our ',
                              style: GoogleFonts.workSans(
                                color: AppColors.mutedRed,
                                fontSize: 14,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Terms of Service',
                                  style: GoogleFonts.workSans(
                                    color: AppColors.primary,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Delegate that shrinks the logo + fades the tagline/subtitle as the user
/// scrolls, while staying pinned to the top of the screen.
///
/// IMPORTANT FIX: the returned widget is wrapped in SizedBox.expand() so it
/// always exactly matches the extent the sliver framework is currently
/// giving it. Returning a widget that's loosely sized (e.g. a bare
/// Container/Column) is what causes the
/// "layoutExtent exceeds paintExtent" SliverGeometry assertion.
class _CollapsingLogoHeaderDelegate extends SliverPersistentHeaderDelegate {
  _CollapsingLogoHeaderDelegate({
    required this.maxExtent,
    required this.minExtent,
  });

  @override
  final double maxExtent;
  @override
  final double minExtent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final double range = maxExtent - minExtent;
    final double t = range == 0 ? 0 : (shrinkOffset / range).clamp(0.0, 1.0);

    final double logoWidth = _lerp(200, 84, t);
    final double taglineOpacity = (1 - t * 2).clamp(0.0, 1.0);
    final double subtitleOpacity = (1 - t * 3).clamp(0.0, 1.0);
    final double topPadding = _lerp(60, 10, t);

    return SizedBox.expand(
      child: Container(
        alignment: Alignment.topCenter,
        padding: EdgeInsets.only(top: topPadding),
        child: SingleChildScrollView(
          // Prevents overflow errors if the header is squeezed smaller
          // than its content on very small screens — content simply
          // won't be scrollable in normal use since the header isn't
          // user-scrollable itself, this just guards against edge cases.
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: logoWidth,
                child: Image.asset(
                  'assets/images/bloom_logo.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Safe fallback text logo until the real asset is wired up.
                    return Text(
                      'Bloom',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dancingScript(
                        fontSize: logoWidth * 0.28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    );
                  },
                ),
              ),
              if (taglineOpacity > 0) ...[
                SizedBox(height: AppDimensions.spaceS),
                Opacity(
                  opacity: taglineOpacity,
                  child: Text(
                    'Fresh Flowers, Everywhere',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.cormorantGaramond(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF4A3A3B),
                    ),
                  ),
                ),
              ],
              if (subtitleOpacity > 0) ...[
                SizedBox(height: AppDimensions.spaceXS),
                Opacity(
                  opacity: subtitleOpacity,
                  child: Text(
                    'Delivering happiness with every bloom',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: const Color.fromARGB(255, 96, 81, 82),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  double _lerp(double a, double b, double t) => a + (b - a) * t;

  @override
  bool shouldRebuild(covariant _CollapsingLogoHeaderDelegate oldDelegate) {
    return oldDelegate.maxExtent != maxExtent ||
        oldDelegate.minExtent != minExtent;
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.icon,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final IconData icon;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.dmSans(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFDF2F2),
            borderRadius: BorderRadius.circular(AppDimensions.radiusL),
            border: Border.all(color: AppColors.borderDivider, width: 1.5),
          ),
          child: DropdownButtonFormField<String>(
            initialValue: value,
            onChanged: onChanged,
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Color(0xFF7A686A),
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              prefixIcon: Icon(icon, color: AppColors.primary),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
            ),
            dropdownColor: Colors.white,
            items: items
                .map(
                  (item) => DropdownMenuItem<String>(
                    value: item,
                    child: Text(
                      item,
                      style: GoogleFonts.workSans(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
