import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final int _currentIndex = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          children: [
            _buildProfileCard(),
            const SizedBox(height: AppSpacing.lg),
            _buildPondManagement(),
            const SizedBox(height: AppSpacing.lg),
            _buildNotificationPreferences(),
            const SizedBox(height: AppSpacing.lg),
            _buildThresholdAndConnectivity(),
            const SizedBox(height: AppSpacing.lg),
            _buildAppInfoAndLogout(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == _currentIndex) return;
          if (index == 0) Navigator.of(context).pushReplacementNamed('/dashboard');
          if (index == 1) Navigator.of(context).pushReplacementNamed('/water-quality');
          if (index == 2) Navigator.of(context).pushReplacementNamed('/auto-feeder');
          if (index == 3) Navigator.of(context).pushReplacementNamed('/alerts');
          if (index == 4) Navigator.of(context).pushReplacementNamed('/settings');
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      title: Text('System Settings', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
      actions: [
        IconButton(
          icon: const Icon(Icons.save, color: AppColors.primary),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(color: AppColors.outlineVariant, height: 1),
      ),
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.secondaryFixed, width: 2),
              image: const DecorationImage(
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAWWDUqWuFt_fXZXZI8UJS_-UGo_oAt00j4iCtdvzrBuGOFjYDhshvr248GtFrTurqqukCNynKPkqwJIq2nKJokPJ1e5sJQDn3QbVWLKshOoeQ0fj5WZTDXrxshaBYcPNC6lF4z0bjtrURN9OpVC1dKy438eicfyIIcWM5uaqg6-Hy5LK3jT2eZeVKvLQKOc07Y2f9BnqH6TslJrSBqLd0YJy5ephNb5qsvQ4hKHNj7v5FnoKvWjjaGG2QJZ4PLvRHU06nx9xZU4HgV'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Anders Nielsen', style: AppTypography.headlineMd),
                Text('anders.n@aquacorp.tech', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                Text('+45 23 88 12 99', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildPondManagement() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('POND MANAGEMENT', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
                  Row(
                    children: [
                      const Icon(Icons.water_drop, color: AppColors.secondary, size: 16),
                      const SizedBox(width: 4),
                      Text('6 Ponds Active', style: AppTypography.headlineSm.copyWith(fontSize: 18)),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
                ),
                child: const Text('ADD / EDIT', style: TextStyle(fontSize: 10)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['Main Pond A', 'Nursery B', 'Quarantine 1', 'Grow-out 4'].map((pond) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    border: Border.all(color: AppColors.outlineVariant),
                    borderRadius: BorderRadius.circular(AppRadius.full),
                  ),
                  child: Text(pond, style: AppTypography.bodySm),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationPreferences() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('NOTIFICATION PREFERENCES', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
          const SizedBox(height: 16),
          _buildToggleItem(Icons.opacity, 'Water Quality', 'Alerts for pH, O2, and Ammonia', true),
          const Divider(height: 1),
          _buildToggleItem(Icons.air, 'Aeration Status', 'Pump and blower failures', true),
          const Divider(height: 1),
          _buildToggleItem(Icons.restaurant, 'Feeding Alerts', 'Low hopper levels & completion', false),
          const SizedBox(height: 16),
          Text('DELIVERY METHODS', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildCheckbox('Push Notifications', true),
              const SizedBox(width: 16),
              _buildCheckbox('Email Reports', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildToggleItem(IconData icon, String title, String subtitle, bool value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
                Text(subtitle, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant, fontSize: 12)),
              ],
            ),
          ),
          Switch(value: value, onChanged: (_) {}, activeThumbColor: AppColors.secondary),
        ],
      ),
    );
  }

  Widget _buildCheckbox(String label, bool value) {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(value: value, onChanged: (_) {}, activeColor: AppColors.primary),
        ),
        const SizedBox(width: 4),
        Text(label, style: AppTypography.bodySm),
      ],
    );
  }

  Widget _buildThresholdAndConnectivity() {
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(Icons.tune, 'Threshold Defaults', 'Global sensor calibrations'),
        ),
        const SizedBox(width: AppSpacing.cardGap),
        Expanded(
          child: _buildActionCard(Icons.bluetooth_connected, 'Pair New Device', 'ESP32 Controller', isConnectivity: true),
        ),
      ],
    );
  }

  Widget _buildActionCard(IconData icon, String title, String subtitle, {bool isConnectivity = false}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: isConnectivity ? AppColors.secondary : AppColors.primary),
          const SizedBox(height: 12),
          Text(title, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
          Text(subtitle, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _buildAppInfoAndLogout() {
    return Column(
      children: [
        Text('Aquaculture Command', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
        Text('Version 2.4.12-pro (Build 882)', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/login');
          },
          icon: const Icon(Icons.logout),
          label: const Text('Logout'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.error,
            side: const BorderSide(color: AppColors.error),
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          ),
        ),
      ],
    );
  }
}
