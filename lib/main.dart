import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/auth/login/login_screen.dart';
import 'features/auth/register/register_screen.dart';
import 'features/water/water_quality_screen.dart';
import 'features/water/water_level_screen.dart';
import 'features/water/aeration_control_screen.dart';
import 'features/feeder/auto_feeder_screen.dart';
import 'features/analytics/analytics_screen.dart';
import 'features/alerts/alerts_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/device_setup/pair_device_screen.dart';
import 'features/device_setup/device_setup_screen.dart';
import 'features/calibration/calibration_list_screen.dart';
import 'features/calibration/calibration_flow_screen.dart';

void main() {
  runApp(const AquaSmartApp());
}

class AquaSmartApp extends StatelessWidget {
  const AquaSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AquaSmart Control Center',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/water-quality': (context) => const WaterQualityScreen(),
        '/water-level': (context) => const WaterLevelScreen(),
        '/aeration-control': (context) => const AerationControlScreen(),
        '/auto-feeder': (context) => const AutoFeederScreen(),
        '/analytics': (context) => const AnalyticsScreen(),
        '/alerts': (context) => const AlertsScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/pair-device': (context) => const PairDeviceScreen(),
        '/device-setup': (context) => const DeviceSetupScreen(),
        '/calibration-list': (context) => const CalibrationListScreen(),
        '/calibration-flow': (context) => const CalibrationFlowScreen(),
      },
    );
  }
}
