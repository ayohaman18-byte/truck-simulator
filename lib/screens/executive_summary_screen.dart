import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/bento_card.dart';

class ExecutiveSummaryScreen extends StatelessWidget {
  final bool isSimulating;

  const ExecutiveSummaryScreen({
    super.key,
    required this.isSimulating,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Banner Section
          Container(
            height: 320,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: AppColors.outlineVariant),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2C1C11),
                  AppColors.surfaceLow,
                  Color(0xFF161B22),
                ],
              ),
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Opacity(
                    opacity: 0.15,
                    child: CustomPaint(
                      painter: GridPatternPainter(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer.withValues(alpha: 0.2),
                          border: Border.all(color: AppColors.primaryContainer.withValues(alpha: 0.5)),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: Text(
                          'EXECUTIVE OVERVIEW',
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'African Truck Simulator',
                        style: GoogleFonts.inter(
                          fontSize: 38,
                          fontWeight: FontWeight.w900,
                          color: AppColors.onSurface,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Project Sahara • Next-Gen Logistics & Heavy-Duty Transport Simulation',
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: AppColors.secondary,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          _buildHeaderBadge(
                            icon: Icons.speed,
                            label: 'SIMULATION STATUS',
                            value: isSimulating ? 'RUNNING (60 FPS)' : 'IDLE / READY',
                            color: isSimulating ? AppColors.accentGreen : AppColors.primary,
                          ),
                          const SizedBox(width: 16),
                          _buildHeaderBadge(
                            icon: Icons.public,
                            label: 'MAP COVERAGE',
                            value: 'Trans-African Highway (TAH 1 - 8)',
                            color: AppColors.secondary,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Key Metrics Bento Row
          Row(
            children: [
              Expanded(
                child: BentoCard(
                  title: 'Market Opportunity',
                  trailing: const Icon(Icons.trending_up, color: AppColors.accentGreen),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$1.2B+',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sub-Saharan gaming & simulation market size projections.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BentoCard(
                  title: 'Highway Corridors',
                  trailing: const Icon(Icons.alt_route, color: AppColors.accentBlue),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '56,400 km',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mapped routes across 9 major African trade corridors.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BentoCard(
                  title: 'Vehicle Fleet Specs',
                  trailing: const Icon(Icons.local_shipping, color: AppColors.primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '150+ Models',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Heavy rigs, extreme off-road trailers & fuel tankers.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BentoCard(
                  title: 'Physics Engine',
                  trailing: const Icon(Icons.memory, color: AppColors.accentCyan),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PhysX 5.3',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accentCyan,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Soft-body mud deformation & thermal powertrain simulation.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Architectural Pillars & Core Loop Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Column: Pillars
              Expanded(
                flex: 7,
                child: BentoCard(
                  title: 'Core Architecture Pillars',
                  subtitle: 'Technical foundation powering realism and player immersion.',
                  child: Column(
                    children: [
                      _buildPillarTile(
                        number: '01',
                        title: 'Dynamic Terrain & Weather Simulation',
                        desc: 'Realistic mud mechanics, river crossings, sand drift, and tropical rainstorm visibilities affecting tire traction.',
                        icon: Icons.thunderstorm_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildPillarTile(
                        number: '02',
                        title: 'Modular Powertrain & Thermal Wear',
                        desc: 'Engine heat buildup, differential locking, engine brake simulation, and realistic transmission gear ratios.',
                        icon: Icons.settings_suggest,
                      ),
                      const SizedBox(height: 12),
                      _buildPillarTile(
                        number: '03',
                        title: 'Cross-Border Freight & Customs System',
                        desc: 'Simulated border queues, payload weigh stations, customs paperwork compliance, and toll gate logistics.',
                        icon: Icons.assignment_outlined,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 24),

              // Right Column: Milestones Timeline
              Expanded(
                flex: 5,
                child: BentoCard(
                  title: 'Release Roadmap',
                  subtitle: 'Target development milestones for Project Sahara.',
                  child: Column(
                    children: [
                      _buildMilestone(
                        phase: 'Phase 1 • Q1 2026',
                        title: 'Architecture & Engine Prototype',
                        status: 'COMPLETED',
                        isDone: true,
                      ),
                      const SizedBox(height: 16),
                      _buildMilestone(
                        phase: 'Phase 2 • Q2 2026',
                        title: 'Corridor Mapping & TAH 1 Launch',
                        status: 'IN PROGRESS',
                        isDone: false,
                        isActive: true,
                      ),
                      const SizedBox(height: 16),
                      _buildMilestone(
                        phase: 'Phase 3 • Q3 2026',
                        title: 'Multiplayer Fleet & Customs Beta',
                        status: 'UPCOMING',
                        isDone: false,
                      ),
                      const SizedBox(height: 16),
                      _buildMilestone(
                        phase: 'Phase 4 • Q4 2026',
                        title: 'Global Launch (PC / Mobile / Console)',
                        status: 'PLANNED',
                        isDone: false,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderBadge({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 9,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPillarTile({
    required String number,
    required String title,
    required String desc,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      number,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestone({
    required String phase,
    required String title,
    required String status,
    required bool isDone,
    bool isActive = false,
  }) {
    return Row(
      children: [
        Icon(
          isDone
              ? Icons.check_circle
              : isActive
                  ? Icons.play_circle_fill
                  : Icons.radio_button_unchecked,
          color: isDone
              ? AppColors.accentGreen
              : isActive
                  ? AppColors.primary
                  : AppColors.outline,
          size: 20,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                phase,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: isDone
                ? AppColors.accentGreen.withValues(alpha: 0.1)
                : isActive
                    ? AppColors.primaryContainer.withValues(alpha: 0.2)
                    : AppColors.surfaceHigh,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(
              color: isDone
                  ? AppColors.accentGreen
                  : isActive
                      ? AppColors.primary
                      : AppColors.outlineVariant,
            ),
          ),
          child: Text(
            status,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: isDone
                  ? AppColors.accentGreen
                  : isActive
                      ? AppColors.primary
                      : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 0.5;

    const step = 30.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
