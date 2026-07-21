import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/bento_card.dart';

class EconomyMonetizationScreen extends StatefulWidget {
  final bool isSimulating;

  const EconomyMonetizationScreen({
    super.key,
    required this.isSimulating,
  });

  @override
  State<EconomyMonetizationScreen> createState() => _EconomyMonetizationScreenState();
}

class _EconomyMonetizationScreenState extends State<EconomyMonetizationScreen> {
  double distanceKm = 850;
  double cargoTons = 28;
  String terrainType = 'Gravel'; // Asphalt, Gravel, Extreme

  double get ratePerKm {
    switch (terrainType) {
      case 'Asphalt':
        return 4.50;
      case 'Gravel':
        return 8.20;
      case 'Extreme':
        return 14.20;
      default:
        return 6.00;
    }
  }

  double get grossPayout => distanceKm * ratePerKm * (1 + (cargoTons / 100));
  double get estimatedFuelCost => (distanceKm * 0.45) * 1.40;
  double get borderCustomsFee => distanceKm > 500 ? 240.0 : 120.0;
  double get maintenanceFee => grossPayout * 0.12;
  double get netProfit => grossPayout - estimatedFuelCost - borderCustomsFee - maintenanceFee;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.only(left: 20),
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(color: AppColors.primary, width: 4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ECONOMY & MONETIZATION ARCHITECTURE',
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'In-Game Freight Pricing Engine • Logistics Contracts • Fleet Financing • Monetization Layers',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Interactive Freight Contract Calculator (Flex Row)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Contract Simulator Controls (Flex 7)
              Expanded(
                flex: 7,
                child: BentoCard(
                  title: 'Interactive Freight Contract Payout Calculator',
                  subtitle: 'Simulate driver profit based on distance, payload weight, and corridor difficulty.',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Distance Slider
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Trip Distance:', style: GoogleFonts.inter(color: AppColors.onSurface)),
                          Text(
                            '${distanceKm.toInt()} km',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: distanceKm,
                        min: 100,
                        max: 3000,
                        divisions: 29,
                        activeColor: AppColors.primary,
                        inactiveColor: AppColors.surfaceHighest,
                        onChanged: (val) => setState(() => distanceKm = val),
                      ),
                      const SizedBox(height: 16),

                      // Cargo Weight Slider
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Payload Weight:', style: GoogleFonts.inter(color: AppColors.onSurface)),
                          Text(
                            '${cargoTons.toInt()} Tonnes',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.accentBlue,
                            ),
                          ),
                        ],
                      ),
                      Slider(
                        value: cargoTons,
                        min: 5,
                        max: 50,
                        divisions: 9,
                        activeColor: AppColors.accentBlue,
                        inactiveColor: AppColors.surfaceHighest,
                        onChanged: (val) => setState(() => cargoTons = val),
                      ),
                      const SizedBox(height: 16),

                      // Terrain Selector Chips
                      Text('Corridor Surface Difficulty:', style: GoogleFonts.inter(color: AppColors.onSurface)),
                      const SizedBox(height: 8),
                      Row(
                        children: ['Asphalt', 'Gravel', 'Extreme'].map((t) {
                          final isSel = terrainType == t;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              label: Text(
                                t == 'Asphalt'
                                    ? 'Paved Asphalt (\$4.50/km)'
                                    : t == 'Gravel'
                                        ? 'Corrugated Gravel (\$8.20/km)'
                                        : 'Extreme Mud/Sand (\$14.20/km)',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 11,
                                  color: isSel ? Colors.black : AppColors.onSurface,
                                ),
                              ),
                              selected: isSel,
                              selectedColor: AppColors.primary,
                              backgroundColor: AppColors.surfaceLow,
                              onSelected: (selected) {
                                if (selected) setState(() => terrainType = t);
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 24),

              // Payout Calculation Summary Box (Flex 5)
              Expanded(
                flex: 5,
                child: BentoCard(
                  title: 'Contract Profit Summary',
                  trailing: const Icon(Icons.account_balance_wallet, color: AppColors.accentGreen),
                  child: Column(
                    children: [
                      _buildSummaryRow('Gross Contract Payout', '\$${grossPayout.toStringAsFixed(2)}', AppColors.onSurface),
                      const SizedBox(height: 10),
                      _buildSummaryRow('Estimated Fuel Expense', '-\$${estimatedFuelCost.toStringAsFixed(2)}', AppColors.accentRed),
                      const SizedBox(height: 10),
                      _buildSummaryRow('Customs & Toll Fees', '-\$${borderCustomsFee.toStringAsFixed(2)}', AppColors.accentRed),
                      const SizedBox(height: 10),
                      _buildSummaryRow('Maintenance Overhead (12%)', '-\$${maintenanceFee.toStringAsFixed(2)}', AppColors.accentRed),
                      const Divider(color: AppColors.outlineVariant, height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.accentGreen.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.accentGreen),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'NET DRIVER PROFIT',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: AppColors.accentGreen,
                              ),
                            ),
                            Text(
                              '\$${netProfit.toStringAsFixed(2)}',
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                color: AppColors.accentGreen,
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
          const SizedBox(height: 32),

          // Monetization Architecture Tiers Bento Row
          BentoCard(
            title: 'Monetization Architecture & Live Ops Layers',
            subtitle: 'Balanced player economy featuring free progression alongside premium expansions.',
            child: Row(
              children: [
                Expanded(
                  child: _buildTierCard(
                    title: 'Core Game Access',
                    price: 'Free-to-Play',
                    desc: 'Base game including TAH 1 coastal corridor, 3 starter heavy rigs, and local freight contracts.',
                    badgeColor: AppColors.accentGreen,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTierCard(
                    title: 'Fleet Owner Pass',
                    price: '\$9.99 / Month',
                    desc: 'Unlocks AI logistics dispatching, custom garage customization, and priority customs clearance.',
                    badgeColor: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTierCard(
                    title: 'Corridor Expansion DLCs',
                    price: '\$14.99 Each',
                    desc: 'Sahara Crossing, Great Rift Valley, and Congo Basin extreme off-road expansion maps.',
                    badgeColor: AppColors.accentBlue,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurfaceVariant),
        ),
        Text(
          value,
          style: GoogleFonts.jetBrainsMono(fontSize: 14, fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }

  Widget _buildTierCard({
    required String title,
    required String price,
    required String desc,
    required Color badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: badgeColor),
            ),
            child: Text(
              price,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: badgeColor,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            desc,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
