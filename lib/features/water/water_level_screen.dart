import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class WaterLevelScreen extends StatefulWidget {
  const WaterLevelScreen({super.key});

  @override
  State<WaterLevelScreen> createState() => _WaterLevelScreenState();
}

class _WaterLevelScreenState extends State<WaterLevelScreen> {
  final int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          children: [
            _buildLevelIndicator(),
            const SizedBox(height: AppSpacing.lg),
            _buildManualControls(),
            const SizedBox(height: AppSpacing.lg),
            _buildThresholdSettings(),
            const SizedBox(height: AppSpacing.lg),
            _buildActivityLog(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == _currentIndex) return;
          if (index == 0) Navigator.of(context).pushReplacementNamed('/dashboard');
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface.withOpacity(0.9),
      elevation: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundImage: const NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAAFIThMwOWTB9PiGkOdTfV5aGqTORmHKGufd-rzzS1YTsue_sF0JbJMnQazWQp2RROJrwF0kTwBDgTw_Y5yP9Yo0tdjDTJvDs6PjmB4SRpVIiZF8cftEf9TC6z90vBw09MP72iLuopeIM94KNpTOYy7jx62QcBLB6lMdkKKRJSv0HeBNtND1NGqtQR0uCXc6wAuLxaz2Yk63zLO7WaVrQGhz-i-PGOLEImLliWo506E1p02dw7O39kZ8rPxnRkQflwNxBWDG9cKq2q'),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Level Air', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildLevelIndicator() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CURRENT LEVEL', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surfaceContainerHigh, width: 4),
                color: AppColors.surfaceContainerLowest,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.2),
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(90)),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('85%', style: AppTypography.dataDisplay.copyWith(color: AppColors.primary)),
                      Text('Normal', style: AppTypography.bodySm.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildManualControls() {
    return Row(
      children: [
        Expanded(child: _buildControlButton('POMPA FILL', Icons.water_drop, false)),
        const SizedBox(width: AppSpacing.md),
        Expanded(child: _buildControlButton('POMPA DRAIN', Icons.water, false)),
      ],
    );
  }

  Widget _buildControlButton(String label, IconData icon, bool isActive) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(height: 8),
          Text(label, style: AppTypography.labelMd),
          Text(isActive ? 'Active' : 'Inactive', style: AppTypography.bodySm),
        ],
      ),
    );
  }

  Widget _buildThresholdSettings() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('THRESHOLD SETTINGS', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          _buildThresholdRow('Low Limit Warning', '30%', 0.3),
          const Divider(height: 32),
          _buildThresholdRow('High Limit Warning', '90%', 0.9),
        ],
      ),
    );
  }

  Widget _buildThresholdRow(String label, String value, double progress) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTypography.bodyMd),
            Row(
              children: [
                Text(value, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
                const Icon(Icons.edit, size: 14, color: AppColors.outline),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(value: progress, backgroundColor: AppColors.surfaceContainerHigh, valueColor: const AlwaysStoppedAnimation<Color>(AppColors.error), minHeight: 2),
      ],
    );
  }

  Widget _buildActivityLog() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ACTIVITY LOG', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 16),
          _buildLogItem('Fill pump active for 10 mins', 'Today, 08:00 AM', AppColors.secondary),
          const SizedBox(height: 16),
          _buildLogItem('Drain pump active for 5 mins', 'Yesterday, 14:30 PM', AppColors.outline),
        ],
      ),
    );
  }

  Widget _buildLogItem(String title, String time, Color color) {
    return Row(
      children: [
        Container(width: 4, height: 40, color: color),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.bodyMd),
            Text(time, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }
}
