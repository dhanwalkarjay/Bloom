import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/dimensions.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metrics = [
      ('TOTAL ORDERS', '1,248', '+12%', AppColors.secondary),
      ('REVENUE', '\$52,340', '+8.4%', AppColors.secondary),
      ('LUX REVENUE SHARE', '32%', '+3.1%', AppColors.secondary),
      ('ACTIVE FLORISTS', '156', 'Stable', AppColors.textSecondary),
    ];

    final regions = [
      ('New York', '412', '\$18,240', '35%', '+15%'),
      ('London', '328', '\$14,560', '28%', '+12%'),
      ('Paris', '245', '\$10,120', '19%', '+8%'),
      ('Tokyo', '180', '\$7,420', '14%', '+5%'),
    ];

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
          'Bloom Admin',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Title
            Text(
              'Marketplace Overview',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Performance metrics for the current billing cycle.',
              style: GoogleFonts.workSans(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: AppDimensions.spaceXL),

            // Quick actions buttons
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.borderDivider),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusM)),
                  ),
                  icon: const Icon(Icons.calendar_month_outlined, size: 16),
                  label: Text('Last 30 Days', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                SizedBox(width: AppDimensions.spaceM),
                OutlinedButton.icon(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.borderDivider),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusM)),
                  ),
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: Text('Export CSV', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            SizedBox(height: AppDimensions.spaceXXL),

            // Metrics grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: metrics.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                mainAxisExtent: 110,
              ),
              itemBuilder: (context, index) {
                final metric = metrics[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                    border: Border.all(color: AppColors.borderDivider, width: 1.0),
                  ),
                  padding: EdgeInsets.all(AppDimensions.spaceL),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        metric.$1,
                        style: GoogleFonts.dmSans(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            metric.$2,
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            metric.$3,
                            style: GoogleFonts.workSans(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: metric.$4,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: AppDimensions.space3XL),

            // Orders over time chart container
            Text(
              'Orders Over Time',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              height: 240,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                border: Border.all(color: AppColors.borderDivider, width: 1.0),
              ),
              padding: EdgeInsets.all(AppDimensions.spaceXL),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildLegendItem('Global Orders', AppColors.primary),
                      const SizedBox(width: 18),
                      _buildLegendItem('LUX Orders', AppColors.luxAccent),
                    ],
                  ),
                  const Spacer(),
                  // Mock Chart visual bars representing chart columns
                  SizedBox(
                    height: 120,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(4, (index) {
                        final heights = [
                          (global: 40.0, lux: 15.0),
                          (global: 60.0, lux: 22.0),
                          (global: 85.0, lux: 35.0),
                          (global: 110.0, lux: 48.0),
                        ];
                        final h = heights[index];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(width: 14, height: h.global, color: AppColors.primary),
                                SizedBox(width: AppDimensions.spaceXS),
                                Container(width: 14, height: h.lux, color: AppColors.luxAccent),
                              ],
                            ),
                          ],
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildChartLabel('30 DAYS AGO'),
                      _buildChartLabel('20 DAYS AGO'),
                      _buildChartLabel('10 DAYS AGO'),
                      _buildChartLabel('TODAY', isHighlight: true),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: AppDimensions.space3XL),

            // Top Performing Regions Section
            Row(
              children: [
                Text(
                  'Top Performing Regions',
                  style: GoogleFonts.cormorantGaramond(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All Regions',
                    style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                border: Border.all(color: AppColors.borderDivider, width: 1.0),
              ),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(2.5),
                  1: FlexColumnWidth(1.8),
                  2: FlexColumnWidth(2.0),
                  3: FlexColumnWidth(1.8),
                },
                children: [
                  TableRow(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: AppColors.borderDivider, width: 1.0)),
                    ),
                    children: [
                      _buildTableHeader('CITY'),
                      _buildTableHeader('ORDERS'),
                      _buildTableHeader('REVENUE'),
                      _buildTableHeader('TREND'),
                    ],
                  ),
                  ...regions.map((reg) {
                    return TableRow(
                      children: [
                        _buildTableCell(reg.$1, isBold: true),
                        _buildTableCell(reg.$2),
                        _buildTableCell(reg.$3),
                        _buildTableCell(reg.$5, color: AppColors.secondary),
                      ],
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: GoogleFonts.workSans(
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildChartLabel(String label, {bool isHighlight = false}) {
    return Text(
      label,
      style: GoogleFonts.dmSans(
        fontSize: 9,
        fontWeight: FontWeight.bold,
        color: isHighlight ? AppColors.primary : AppColors.textSecondary,
      ),
    );
  }

  Widget _buildTableHeader(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Text(
        label,
        style: GoogleFonts.dmSans(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildTableCell(String value, {bool isBold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Text(
        value,
        style: GoogleFonts.workSans(
          fontSize: 14,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          color: color ?? AppColors.textPrimary,
        ),
      ),
    );
  }
}
