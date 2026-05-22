import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class AutoFeederScreen extends StatefulWidget {
  const AutoFeederScreen({super.key});

  @override
  State<AutoFeederScreen> createState() => _AutoFeederScreenState();
}

class _AutoFeederScreenState extends State<AutoFeederScreen> {
  final int _currentIndex = 2; // "Feeder" tab
  double _currentDose = 500.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPondSelector(),
            const SizedBox(height: AppSpacing.lg),
            _buildFeedStockIndicator(),
            const SizedBox(height: AppSpacing.lg),
            _buildFeedingSchedule(),
            const SizedBox(height: AppSpacing.lg),
            _buildDoseConfiguration(),
            const SizedBox(height: AppSpacing.lg),
            _buildManualFeedingAction(),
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
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(color: AppColors.primaryContainer, shape: BoxShape.circle),
            child: const Icon(Icons.account_circle, color: AppColors.onPrimaryContainer, size: 20),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Auto Feeder', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.onSurfaceVariant),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildPondSelector() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.grid_view, color: AppColors.primary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Text('Kolam Lele 1', style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
            ],
          ),
          const Icon(Icons.expand_more, color: AppColors.outline),
        ],
      ),
    );
  }

  Widget _buildFeedStockIndicator() {
    return Container(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.inventory_2_outlined, size: 16, color: AppColors.outline),
                      const SizedBox(width: 4),
                      Text('SILO STATUS', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
                    ],
                  ),
                  Text('Feed Stock', style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
                ],
              ),
              Text('65%', style: AppTypography.dataDisplay.copyWith(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
            child: const LinearProgressIndicator(
              value: 0.65,
              backgroundColor: AppColors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 24,
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.schedule, size: 14, color: AppColors.onSurfaceVariant),
                const SizedBox(width: 4),
                Text('Estimasi: 4 hari tersisa', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedingSchedule() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.calendar_month, size: 16, color: AppColors.outline),
            const SizedBox(width: 8),
            Text('JADWAL HARI INI', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        _buildScheduleItem('07:00', 'Pagi', '500g', 'SELESAI', AppColors.secondary, Icons.check_circle),
        const SizedBox(height: AppSpacing.sm),
        _buildScheduleItem('12:00', 'Siang', '500g', 'BERIKUTNYA', AppColors.primary, Icons.play_circle, isActive: true),
        const SizedBox(height: AppSpacing.sm),
        _buildScheduleItem('17:00', 'Sore', '500g', 'MENUNGGU', AppColors.outline, Icons.hourglass_empty, isPending: true),
      ],
    );
  }

  Widget _buildScheduleItem(String time, String period, String weight, String status, Color color, IconData icon, {bool isActive = false, bool isPending = false}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryContainer : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: isActive ? AppColors.primary : AppColors.outlineVariant),
        boxShadow: isActive ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 8)] : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 4, height: 40, color: isPending ? AppColors.outlineVariant : color),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: time, style: AppTypography.headlineSm.copyWith(color: isActive ? Colors.white : AppColors.onSurface)),
                        TextSpan(text: ' $period', style: AppTypography.bodySm.copyWith(color: isActive ? Colors.white70 : AppColors.onSurfaceVariant)),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Icon(icon, size: 14, color: isActive ? AppColors.secondaryFixed : color),
                      const SizedBox(width: 4),
                      Text(status, style: AppTypography.labelMd.copyWith(color: isActive ? AppColors.secondaryFixed : color)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: isActive ? AppColors.surfaceTint.withOpacity(0.3) : AppColors.surfaceContainer, borderRadius: BorderRadius.circular(AppRadius.sm)),
            child: Text(weight, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold, color: isActive ? Colors.white : AppColors.primary)),
          ),
        ],
      ),
    );
  }

  Widget _buildDoseConfiguration() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.tune, size: 16, color: AppColors.outline),
                      const SizedBox(width: 4),
                      Text('KONFIGURASI', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
                    ],
                  ),
                  Text('Dosis per Sesi', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(AppRadius.md)),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: _currentDose.toInt().toString(), style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
                      TextSpan(text: 'g', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.surfaceContainerHigh,
              thumbColor: AppColors.primary,
              overlayColor: AppColors.primary.withOpacity(0.1),
              trackHeight: 8,
            ),
            child: Slider(
              value: _currentDose,
              min: 100,
              max: 1000,
              divisions: 18,
              onChanged: (val) => setState(() => _currentDose = val),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('100g', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
              Text('1000g', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildManualFeedingAction() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 64,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
              elevation: 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.sensors),
                const SizedBox(width: 12),
                Text('Feeding Sekarang', style: AppTypography.headlineSm.copyWith(color: Colors.white)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.info_outline, size: 16, color: AppColors.outline),
            const SizedBox(width: 4),
            Text('Tindakan ini akan mengabaikan jadwal terdekat.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }
}
