import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/bento_card.dart';

class CorridorFilter {
  final String id;
  final String label;
  final Color color;

  const CorridorFilter(this.id, this.label, this.color);
}

class MapCorridorsScreen extends StatefulWidget {
  final bool isSimulating;

  const MapCorridorsScreen({
    super.key,
    required this.isSimulating,
  });

  @override
  State<MapCorridorsScreen> createState() => _MapCorridorsScreenState();
}

class _MapCorridorsScreenState extends State<MapCorridorsScreen> {
  String selectedCorridor = 'ALL';
  String selectedHub = 'Nairobi Hub';

  final List<CorridorFilter> filters = const [
    CorridorFilter('ALL', 'All Corridors', AppColors.primary),
    CorridorFilter('TAH1', 'TAH 1 (Coast)', AppColors.accentBlue),
    CorridorFilter('TAH2', 'TAH 2 (Desert)', AppColors.primary),
    CorridorFilter('TAH4', 'TAH 4 (N-S)', AppColors.accentGreen),
    CorridorFilter('TAH7', 'TAH 7 (West)', AppColors.accentRed),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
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
                  'TRANS-AFRICAN HIGHWAY NETWORK',
                  style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: AppColors.onSurface,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Visualizing the corridor backbone for simulator routing. High-fidelity mapping of infrastructure, node clusters, and surface conditions.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Main Map & Sidebar Bento Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Main Interactive Map HUD (Flex 8)
              Expanded(
                flex: 8,
                child: Column(
                  children: [
                    Container(
                      height: 540,
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLow,
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: AppColors.outlineVariant),
                      ),
                      child: Stack(
                        children: [
                          // Custom Map Painter
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: CustomPaint(
                                painter: AfricanMapPainter(
                                  selectedCorridor: selectedCorridor,
                                  isSimulating: widget.isSimulating,
                                ),
                              ),
                            ),
                          ),

                          // Top Control Overlay
                          Positioned(
                            top: 16,
                            left: 16,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceHighest
                                    .withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(4),
                                border:
                                    Border.all(color: AppColors.outlineVariant),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CORRIDOR OVERLAY FILTER',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: filters.map((f) {
                                      final isSelected =
                                          selectedCorridor == f.id;
                                      return ChoiceChip(
                                        label: Text(
                                          f.label,
                                          style: GoogleFonts.jetBrainsMono(
                                            fontSize: 11,
                                            fontWeight: isSelected
                                                ? FontWeight.bold
                                                : FontWeight.normal,
                                            color: isSelected
                                                ? Colors.black
                                                : AppColors.onSurface,
                                          ),
                                        ),
                                        selected: isSelected,
                                        selectedColor: f.color,
                                        backgroundColor: AppColors.surfaceLow,
                                        onSelected: (selected) {
                                          if (selected) {
                                            setState(
                                                () => selectedCorridor = f.id);
                                          }
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // HUD Coordinate Readout Overlay
                          Positioned(
                            bottom: 16,
                            right: 16,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceHighest
                                    .withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(4),
                                border:
                                    Border.all(color: AppColors.outlineVariant),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'CENTER LAT: -1.2921 | LNG: 36.8219',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 11,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  Text(
                                    'ZOOM: 1.25x • NODE: NAIROBI_HUB',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: 11,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  if (widget.isSimulating)
                                    Text(
                                      '● TELEMETRY STREAMING LIVE',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.accentGreen,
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
              ),
              const SizedBox(width: 24),

              // Strategic Hubs Side Panel (Flex 4)
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    BentoCard(
                      title: 'Strategic Logistics Hubs',
                      trailing: const Icon(Icons.hub, color: AppColors.primary),
                      child: Column(
                        children: [
                          _buildHubCategory('NORTH CLUSTER', [
                            _HubNode('Cairo Central Node', '7 Active Routes',
                                'PAVED / BORDER COMPLIANT'),
                            _HubNode('Casablanca Terminal', '5 Active Routes',
                                'PORT LOGISTICS HUB'),
                          ]),
                          const SizedBox(height: 16),
                          _buildHubCategory('WEST CLUSTER', [
                            _HubNode('Lagos Freight Hub', '9 Active Routes',
                                'HEAVY CORRIDOR TRAFFIC'),
                            _HubNode('Abidjan Port Depot', '4 Active Routes',
                                'COASTAL FREIGHT'),
                          ]),
                          const SizedBox(height: 16),
                          _buildHubCategory('EAST CLUSTER', [
                            _HubNode('Nairobi Junction', '8 Active Routes',
                                'SAVANNAH & MOUNTAIN LOGISTICS'),
                            _HubNode('Mombasa Port Terminal', '3 Active Routes',
                                'MARITIME INGESTION'),
                          ]),
                          const SizedBox(height: 16),
                          _buildHubCategory('SOUTH CLUSTER', [
                            _HubNode('Johannesburg Complex', '12 Active Routes',
                                'MINING & HEAVY FLEET'),
                          ]),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Surface Condition & Route Specs Bento Grid
          Row(
            children: [
              Expanded(
                child: BentoCard(
                  title: 'Surface Condition Distribution',
                  subtitle:
                      'Simulated physics terrain classification across routes.',
                  child: Column(
                    children: [
                      _buildSurfaceProgress('Paved Highways / Asphalt', 0.42,
                          AppColors.accentGreen, '42% (23,688 km)'),
                      const SizedBox(height: 12),
                      _buildSurfaceProgress('Corrugated Gravel & Dirt', 0.38,
                          AppColors.primary, '38% (21,432 km)'),
                      const SizedBox(height: 12),
                      _buildSurfaceProgress('Extreme Mud & Sand Tracks', 0.20,
                          AppColors.accentRed, '20% (11,280 km)'),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: BentoCard(
                  title: 'Border Clearance & Customs Queues',
                  subtitle:
                      'Simulated delay variables at international checkpoints.',
                  child: Column(
                    children: [
                      _buildBorderMetric(
                          'Malaba Border (KE/UG)',
                          'Avg Wait: 3.2 hrs',
                          'CUSTOMS VERIFIED',
                          AppColors.accentGreen),
                      const SizedBox(height: 10),
                      _buildBorderMetric(
                          'Beitbridge Border (ZA/ZW)',
                          'Avg Wait: 6.8 hrs',
                          'HIGH CONGESTION',
                          AppColors.accentRed),
                      const SizedBox(height: 10),
                      _buildBorderMetric(
                          'Seme Border (NG/BJ)',
                          'Avg Wait: 2.1 hrs',
                          'FAST TRACK ENABLED',
                          AppColors.accentBlue),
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

  Widget _buildHubCategory(String title, List<_HubNode> nodes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.onSurfaceVariant,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        ...nodes.map((node) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceLowest,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        node.name,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.onSurface,
                        ),
                      ),
                      Text(
                        node.sub,
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceHigh,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      node.status,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 9,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _buildSurfaceProgress(
      String title, double factor, Color color, String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style:
                  GoogleFonts.inter(fontSize: 13, color: AppColors.onSurface),
            ),
            Text(
              text,
              style: GoogleFonts.jetBrainsMono(
                  fontSize: 12, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: factor,
          backgroundColor: AppColors.surfaceLowest,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildBorderMetric(
      String name, String wait, String status, Color statusColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceLowest,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: AppColors.onSurface),
              ),
              Text(
                wait,
                style: GoogleFonts.jetBrainsMono(
                    fontSize: 11, color: AppColors.onSurfaceVariant),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: statusColor),
            ),
            child: Text(
              status,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: statusColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HubNode {
  final String name;
  final String sub;
  final String status;

  const _HubNode(this.name, this.sub, this.status);
}

class AfricanMapPainter extends CustomPainter {
  final String selectedCorridor;
  final bool isSimulating;

  AfricanMapPainter({
    required this.selectedCorridor,
    required this.isSimulating,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()..color = const Color(0xFF14171A);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final gridPaint = Paint()
      ..color = AppColors.outlineVariant.withValues(alpha: 0.3)
      ..strokeWidth = 0.5;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // Stylized African Continent Outline Path
    final africaPath = Path()
      ..moveTo(size.width * 0.35, size.height * 0.15) // NW Africa
      ..lineTo(size.width * 0.65, size.height * 0.15) // N Africa (Cairo)
      ..lineTo(size.width * 0.75, size.height * 0.35) // Horn of Africa
      ..lineTo(size.width * 0.68, size.height * 0.65) // SE Africa
      ..lineTo(
          size.width * 0.52, size.height * 0.88) // Cape Town / South Africa
      ..lineTo(size.width * 0.35, size.height * 0.65) // SW Africa
      ..lineTo(size.width * 0.20, size.height * 0.45) // West Africa Coast
      ..lineTo(size.width * 0.20, size.height * 0.28) // Dakar
      ..close();

    final landPaint = Paint()
      ..color = const Color(0xFF1E2328)
      ..style = PaintingStyle.fill;
    canvas.drawPath(africaPath, landPaint);

    final borderPaint = Paint()
      ..color = AppColors.outline.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(africaPath, borderPaint);

    // Highway Corridor Lines
    final tah1Path = Path() // Coast
      ..moveTo(size.width * 0.65, size.height * 0.15)
      ..lineTo(size.width * 0.35, size.height * 0.15)
      ..lineTo(size.width * 0.20, size.height * 0.28);

    final tah2Path = Path() // Desert
      ..moveTo(size.width * 0.45, size.height * 0.15)
      ..lineTo(size.width * 0.38, size.height * 0.45);

    final tah4Path = Path() // N-S
      ..moveTo(size.width * 0.65, size.height * 0.15)
      ..lineTo(size.width * 0.62, size.height * 0.45)
      ..lineTo(size.width * 0.52, size.height * 0.88);

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    if (selectedCorridor == 'ALL' || selectedCorridor == 'TAH1') {
      linePaint.color = AppColors.accentBlue;
      canvas.drawPath(tah1Path, linePaint);
    }
    if (selectedCorridor == 'ALL' || selectedCorridor == 'TAH2') {
      linePaint.color = AppColors.primary;
      canvas.drawPath(tah2Path, linePaint);
    }
    if (selectedCorridor == 'ALL' || selectedCorridor == 'TAH4') {
      linePaint.color = AppColors.accentGreen;
      canvas.drawPath(tah4Path, linePaint);
    }

    // Node Markers
    final nodes = [
      Offset(size.width * 0.65, size.height * 0.15), // Cairo
      Offset(size.width * 0.35, size.height * 0.15), // Casablanca
      Offset(size.width * 0.38, size.height * 0.45), // Lagos
      Offset(size.width * 0.62, size.height * 0.45), // Nairobi
      Offset(size.width * 0.52, size.height * 0.88), // Johannesburg
    ];

    final nodePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    for (final node in nodes) {
      canvas.drawCircle(node, 6, nodePaint);
      canvas.drawCircle(
        node,
        10,
        Paint()
          ..color = AppColors.primary.withValues(alpha: 0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant AfricanMapPainter oldDelegate) {
    return oldDelegate.selectedCorridor != selectedCorridor ||
        oldDelegate.isSimulating != isSimulating;
  }
}
