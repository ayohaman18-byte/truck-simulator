import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/top_app_bar.dart';
import 'widgets/side_nav_bar.dart';
import 'screens/executive_summary_screen.dart';
import 'screens/map_corridors_screen.dart';
import 'screens/vehicle_systems_screen.dart';
import 'screens/economy_monetization_screen.dart';
import 'screens/technical_architecture_screen.dart';

void main() {
  runApp(const AfricanTruckSimulatorApp());
}

class AfricanTruckSimulatorApp extends StatelessWidget {
  const AfricanTruckSimulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'African Truck Simulator Technical Architecture',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainShellScreen(),
    );
  }
}

class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _selectedIndex = 0;
  bool _isSimulating = false;

  void _toggleSimulation() {
    setState(() {
      _isSimulating = !_isSimulating;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isSimulating
              ? '● Live Simulation Run Started (60 FPS Telemetry Ingestion)'
              : '■ Simulation Halting... System State Saved.',
        ),
        backgroundColor:
            _isSimulating ? AppColors.accentGreen : AppColors.primaryContainer,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      ExecutiveSummaryScreen(isSimulating: _isSimulating),
      MapCorridorsScreen(isSimulating: _isSimulating),
      VehicleSystemsScreen(isSimulating: _isSimulating),
      EconomyMonetizationScreen(isSimulating: _isSimulating),
      TechnicalArchitectureScreen(isSimulating: _isSimulating),
    ];

    return Scaffold(
      appBar: CustomTopAppBar(
        isSimulating: _isSimulating,
        onToggleSimulation: _toggleSimulation,
      ),
      body: Row(
        children: [
          CustomSideNavBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: screens,
            ),
          ),
        ],
      ),
    );
  }
}
