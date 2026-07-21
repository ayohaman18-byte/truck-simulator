import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/bento_card.dart';

class VehicleSystemsScreen extends StatefulWidget {
  final bool isSimulating;

  const VehicleSystemsScreen({
    super.key,
    required this.isSimulating,
  });

  @override
  State<VehicleSystemsScreen> createState() => _VehicleSystemsScreenState();
}

class _VehicleSystemsScreenState extends State<VehicleSystemsScreen> {
  String selectedModel = 'Titan 8x8 Sahara Heavy';

  double engineTemp = 88.5; // Celsius
  double rpm = 1850;
  double fuelBurn = 42.4; // L/100km
  double tireWear = 16.0; // % wear

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SYSTEMS_CORE_V2.0',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Vehicle Systems & Fleet Architecture',
                    style: GoogleFonts.inter(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainer.withValues(alpha: 0.15),
                  border: Border.all(color: AppColors.primaryContainer),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  'INTERFACE_STRICT (ITruck)',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // ITruck Modular Contract Bento Box
          BentoCard(
            title: 'ITruck Universal Interface Contract',
            subtitle: 'Standardized modular interface powering physics, telemetry, and damage propagation.',
            child: Row(
              children: [
                Expanded(
                  child: _buildInterfaceModule(
                    title: 'Drivetrain & Powertrain',
                    icon: Icons.settings_input_component,
                    methods: ['getTorqueCurve()', 'getGearingRatio()', 'calculateFuelBurn()'],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInterfaceModule(
                    title: 'Telemetry & IoT Stream',
                    icon: Icons.sensors,
                    methods: ['broadcastCoords()', 'onCriticalFailure()', 'pollHeatSensors()'],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildInterfaceModule(
                    title: 'Maintenance & Diagnostics',
                    icon: Icons.build,
                    methods: ['getEngineWear()', 'getTireDegradation()', 'applyOilCooling()'],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Live Vehicle Diagnostics & Telemetry Dashboard
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vehicle Selector & Telemetry Cards (Flex 7)
              Expanded(
                flex: 7,
                child: BentoCard(
                  title: 'Real-Time Telemetry & Powertrain Dynamics',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: widget.isSimulating ? AppColors.accentGreen.withValues(alpha: 0.2) : AppColors.surfaceHighest,
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      widget.isSimulating ? '● TELEMETRY STREAMING' : 'IDLE PREVIEW',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: widget.isSimulating ? AppColors.accentGreen : AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Vehicle Model Specs Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceLowest,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.outlineVariant),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondaryContainer,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Icon(Icons.airport_shuttle, color: AppColors.primary, size: 28),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Titan 8x8 Sahara Heavy Rig',
                                      style: GoogleFonts.inter(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.onSurface,
                                      ),
                                    ),
                                    Text(
                                      '16.4L V8 Turbo Diesel • 750 HP • 3,500 Nm Torque',
                                      style: GoogleFonts.jetBrainsMono(
                                        fontSize: 11,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceHigh,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'HEAVY CATEGORY CLASS-5',
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Live Gauges Grid
                      Row(
                        children: [
                          Expanded(
                            child: _buildGaugeCard(
                              label: 'ENGINE TEMP',
                              value: '${widget.isSimulating ? (engineTemp + 4.2).toStringAsFixed(1) : "88.5"} °C',
                              status: 'NORMAL (OPTIMAL)',
                              color: AppColors.accentGreen,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildGaugeCard(
                              label: 'ENGINE RPM',
                              value: widget.isSimulating ? '2,150 RPM' : '1,850 RPM',
                              status: 'GEAR 6 / 12',
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildGaugeCard(
                              label: 'FUEL BURN',
                              value: '${widget.isSimulating ? "48.2" : "42.4"} L/100km',
                              status: 'LOAD: 38 TONNES',
                              color: AppColors.accentBlue,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 24),

              // Component Health & Wear Monitor (Flex 5)
              Expanded(
                flex: 5,
                child: BentoCard(
                  title: 'Component Health & Thermal Degradation',
                  subtitle: 'Simulated wear & tear based on road surface severity.',
                  child: Column(
                    children: [
                      _buildHealthBar('Engine Block & Turbocharger', 0.92, AppColors.accentGreen, '92% Healthy'),
                      const SizedBox(height: 14),
                      _buildHealthBar('All-Terrain Heavy Tires (8x8)', 0.78, AppColors.primary, '78% Healthy'),
                      const SizedBox(height: 14),
                      _buildHealthBar('Retarder & Brake Pads', 0.85, AppColors.accentGreen, '85% Healthy'),
                      const SizedBox(height: 14),
                      _buildHealthBar('Transmission & Gearbox', 0.88, AppColors.accentGreen, '88% Healthy'),
                      const SizedBox(height: 14),
                      _buildHealthBar('Suspension & Axle Dampers', 0.65, AppColors.accentRed, '65% (Needs Inspection)'),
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

  Widget _buildInterfaceModule({
    required String title,
    required IconData icon,
    required List<String> methods,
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
          Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 20),
              const SizedBox(width: 10),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...methods.map(
            (m) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '• $m',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGaugeCard({
    required String label,
    required String value,
    required String status,
    required Color color,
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
          Text(
            label,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10,
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            status,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 9,
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHealthBar(String title, double value, Color color, String statusText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.onSurface),
            ),
            Text(
              statusText,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        LinearProgressIndicator(
          value: value,
          backgroundColor: AppColors.surfaceLowest,
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 6,
          borderRadius: BorderRadius.circular(3),
        ),
      ],
    );
  }
}
