import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class CalibrationListScreen extends StatelessWidget {
  const CalibrationListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: AppSpacing.lg),
            _buildSensorCard(
              context,
              title: 'pH Sensor Main Basin',
              status: 'Needs Calibration',
              reading: '7.4',
              unit: 'pH',
              lastCalibrated: '14 days ago',
              icon: Icons.science,
              color: AppColors.error,
              showAction: true,
            ),
            const SizedBox(height: AppSpacing.md),
            _buildSensorCard(
              context,
              title: 'Temp Probe Alpha',
              status: 'Connected & Calibrated',
              reading: '22.4',
              unit: '°C',
              lastCalibrated: '2 days ago',
              icon: Icons.device_thermostat,
              color: AppColors.secondary,
            ),
            const SizedBox(height: AppSpacing.md),
            _buildSensorCard(
              context,
              title: 'Depth Sensor Beta',
              status: 'Connected & Calibrated',
              reading: '1.8',
              unit: 'm',
              lastCalibrated: '30 days ago',
              icon: Icons.water,
              color: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface.withOpacity(0.9),
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.person_outline, color: AppColors.primary),
        onPressed: () {},
      ),
      title: Text('Aquaculture Command', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hardware Calibration', style: AppTypography.headlineMd),
            Text('Manage and align your aquatic sensors.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add', style: TextStyle(fontSize: 12)),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildSensorCard(
    BuildContext context, {
    required String title,
    required String status,
    required String reading,
    required String unit,
    required String lastCalibrated,
    required IconData icon,
    required Color color,
    bool showAction = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant.withOpacity(0.5)),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 4, decoration: BoxDecoration(color: color, borderRadius: const BorderRadius.horizontal(left: Radius.circular(2)))),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                              child: Icon(icon, color: color, size: 20),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(title, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
                                Row(
                                  children: [
                                    Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                                    const SizedBox(width: 6),
                                    Text(status, style: AppTypography.bodySm.copyWith(color: color, fontSize: 12)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        if (showAction)
                          ElevatedButton(
                            onPressed: () => Navigator.pushNamed(context, '/calibration-flow'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            ),
                            child: const Text('Calibrate Now', style: TextStyle(fontSize: 10)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('CURRENT READING', style: AppTypography.labelMd.copyWith(color: AppColors.outline, fontSize: 10)),
                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(text: reading, style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
                                      TextSpan(text: ' $unit', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 32),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('LAST CALIBRATED', style: AppTypography.labelMd.copyWith(color: AppColors.outline, fontSize: 10)),
                                const SizedBox(height: 4),
                                Text(lastCalibrated, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                              ],
                            ),
                          ],
                        ),
                        Icon(Icons.bluetooth_connected, color: AppColors.outline.withOpacity(0.5), size: 18),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
