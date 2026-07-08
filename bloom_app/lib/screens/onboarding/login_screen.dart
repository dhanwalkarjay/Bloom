import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../data/repositories/auth_repository.dart';
import '../../widgets/common/primary_button.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthRepository _authRepository = AuthRepository();
  final TextEditingController _phoneController = TextEditingController();

  static const List<_CountryCodeItem> _countryCodes = [
    _CountryCodeItem(code: '+1'),
    _CountryCodeItem(code: '+44'),
    _CountryCodeItem(code: '+91'),
  ];

  _CountryCodeItem _selectedCountryCode = _countryCodes.first;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a phone number.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final fullPhone = '${_selectedCountryCode.code} $phone';
      final success = await _authRepository.sendOtp(fullPhone);
      if (!mounted) {
        return;
      }
      if (success) {
        context.goNamed('otpVerify', queryParameters: {'phone': fullPhone});
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(color: Colors.white.withValues(alpha: 0.10)),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Opacity(
                opacity: 0.18,
                child: Image.asset(
                  'assets/images/BG_screen.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _BloomWordMark(width: 150),
                    const SizedBox(height: 32),
                    Text(
                      'Welcome back',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 42,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF221A1B),
                        height: 1.05,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Hand-picked freshness, delivered to your door.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6F5E60),
                          height: 1.35,
                        ),
                      ),
                    ),
                    const SizedBox(height: 36),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Phone Number',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5D4E50),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _CountryCodeDropdown(
                          value: _selectedCountryCode,
                          items: _countryCodes,
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setState(() => _selectedCountryCode = value);
                          },
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: TextField(
                            controller: _phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              hintText: '201 555 0123',
                              hintStyle: GoogleFonts.cormorantGaramond(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF6F5E60),
                                height: 1.35,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 22,
                                vertical: 20,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(18),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    PrimaryButton(
                      label: 'Send OTP',
                      isLoading: _isLoading,
                      onPressed: _sendOtp,
                    ),
                    const SizedBox(height: 28),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Continue with email instead',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF5C4E50),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryCodeDropdown extends StatelessWidget {
  const _CountryCodeDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final _CountryCodeItem value;
  final List<_CountryCodeItem> items;
  final ValueChanged<_CountryCodeItem?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: DropdownButtonFormField<_CountryCodeItem>(
        value: value,
        onChanged: onChanged,
        isExpanded: true,
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: Color(0xFF8B7B7D),
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 18,
          ),
        ),
        items: items
            .map(
              (item) => DropdownMenuItem<_CountryCodeItem>(
                value: item,
                child: Text(
                  '${item.code}',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6F5E60),
                    height: 1.35,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _CountryCodeItem {
  const _CountryCodeItem({required this.code});

  final String code;
}

class _BloomWordMark extends StatelessWidget {
  const _BloomWordMark({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/bloom_logo.png',
      width: width,
      fit: BoxFit.contain,
    );
  }
}
