import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class CustomTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isSimulating;
  final VoidCallback onToggleSimulation;

  const CustomTopAppBar({
    super.key,
    required this.isSimulating,
    required this.onToggleSimulation,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(
          bottom: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Brand Title
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.local_shipping,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'African Truck Simulator',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),

          // Right Controls & Actions
          Row(
            children: [
              // Search Input Box
              Container(
                width: 260,
                height: 38,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppColors.onSurfaceVariant, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Search Documentation...',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.onSurfaceVariant.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),

              // Version Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHighest,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'v1.0.4-beta',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Run Simulation Button
              ElevatedButton.icon(
                onPressed: onToggleSimulation,
                icon: Icon(
                  isSimulating ? Icons.pause_circle : Icons.play_arrow,
                  size: 18,
                ),
                label: Text(
                  isSimulating ? 'HALT SIMULATION' : 'RUN SIMULATION',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSimulating ? AppColors.accentRed : AppColors.primaryContainer,
                  foregroundColor: isSimulating ? Colors.white : AppColors.onPrimaryContainer,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Action Icons
              IconButton(
                icon: const Icon(Icons.settings_outlined, color: AppColors.onSurfaceVariant),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Settings menu opened')),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.notifications_outlined, color: AppColors.onSurfaceVariant),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('No new telemetry alerts')),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
