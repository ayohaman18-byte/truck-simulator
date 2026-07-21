import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/bento_card.dart';

class TechnicalArchitectureScreen extends StatelessWidget {
  final bool isSimulating;

  const TechnicalArchitectureScreen({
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
                  'SYSTEM ARCHITECTURE & INFRASTRUCTURE',
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'High-Availability Cloud Microservices • Multiplayer State Synchronization • Data Pipeline Topology',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Infrastructure Live Telemetry Metrics Row
          Row(
            children: [
              Expanded(
                child: BentoCard(
                  title: 'Cloud Cluster Pods',
                  trailing: const Icon(Icons.cloud_done, color: AppColors.accentGreen),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isSimulating ? '64 Pods (Scaled)' : '48 Pods Online',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Kubernetes GKE Auto-scaling Node Pool',
                        style: GoogleFonts.inter(fontSize: 12, color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BentoCard(
                  title: 'Regional Latency',
                  trailing: const Icon(Icons.network_check, color: AppColors.accentBlue),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '18 ms (Lagos / JHB)',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.accentBlue,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Sub-20ms edge relay routing across Africa',
                        style: GoogleFonts.inter(fontSize: 12, color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: BentoCard(
                  title: 'Physics Sync Rate',
                  trailing: const Icon(Icons.speed, color: AppColors.primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '100 Hz UDP',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'High-frequency vehicle state interpolation',
                        style: GoogleFonts.inter(fontSize: 12, color: AppColors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Multi-Layer Architecture Topology Stack (Bento Box)
          BentoCard(
            title: 'End-to-End System Layer Topology',
            subtitle: 'Microservices architecture powering real-time simulation, contracts, and player progression.',
            child: Column(
              children: [
                _buildArchLayerTile(
                  layerNumber: 'LAYER 1',
                  layerName: 'Client Engine Tier (Unity 6 / Unreal Engine 5.4)',
                  techStack: 'PhysX 5.3 • Dynamic Terrain Deformation • FMOD Spatial Audio • Material Shader Pipeline',
                  icon: Icons.monitor,
                  color: AppColors.primary,
                ),
                const SizedBox(height: 12),
                _buildArchLayerTile(
                  layerNumber: 'LAYER 2',
                  layerName: 'Realtime Fleet Network & State Sync',
                  techStack: 'WebSocket & UDP Relay • Spatial Interest Management • Client-Side Prediction & Reconciliation',
                  icon: Icons.hub,
                  color: AppColors.accentBlue,
                ),
                const SizedBox(height: 12),
                _buildArchLayerTile(
                  layerNumber: 'LAYER 3',
                  layerName: 'Cloud Backend Microservices (Go / gRPC)',
                  techStack: 'Freight Contract Engine • Customs Clearance Validator • Driver Economy Ledger • Matchmaking',
                  icon: Icons.dns,
                  color: AppColors.accentGreen,
                ),
                const SizedBox(height: 12),
                _buildArchLayerTile(
                  layerNumber: 'LAYER 4',
                  layerName: 'Persistence & Database Layer',
                  techStack: 'Cloud Spanner (Global Profiles) • AlloyDB / PostgreSQL (Logistics Data) • Redis Cache',
                  icon: Icons.storage,
                  color: AppColors.accentCyan,
                ),
                const SizedBox(height: 12),
                _buildArchLayerTile(
                  layerNumber: 'LAYER 5',
                  layerName: 'Analytics & LiveOps Telemetry Pipeline',
                  techStack: 'BigQuery Data Warehouse • Google Cloud Dataflow • Real-time Traffic Heatmap Generation',
                  icon: Icons.analytics,
                  color: AppColors.secondary,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArchLayerTile({
    required String layerNumber,
    required String layerName,
    required String techStack,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: color),
            ),
            child: Icon(icon, color: color, size: 24),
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
                      layerName,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.onSurface,
                      ),
                    ),
                    Text(
                      layerNumber,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  techStack,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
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
}
