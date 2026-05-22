import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class WaterQualityScreen extends StatefulWidget {
  const WaterQualityScreen({super.key});

  @override
  State<WaterQualityScreen> createState() => _WaterQualityScreenState();
}

class _WaterQualityScreenState extends State<WaterQualityScreen> {
  final int _currentIndex = 1; // "Water" tab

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
            _buildRealTimeTelemetry(),
            const SizedBox(height: AppSpacing.lg),
            _build7DayAnalysis(),
            const SizedBox(height: AppSpacing.lg),
            _buildParameterThresholds(),
            const SizedBox(height: 100), // Padding for bottom nav
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == _currentIndex) return;
          if (index == 0) Navigator.of(context).pushReplacementNamed('/dashboard');
          if (index == 1) Navigator.of(context).pushReplacementNamed('/water-quality');
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface.withOpacity(0.9),
      elevation: 0,
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuAAFIThMwOWTB9PiGkOdTfV5aGqTORmHKGufd-rzzS1YTsue_sF0JbJMnQazWQp2RROJrwF0kTwBDgTw_Y5yP9Yo0tdjDTJvDs6PjmB4SRpVIiZF8cftEf9TC6z90vBw09MP72iLuopeIM94KNpTOYy7jx62QcBLB6lMdkKKRJSv0HeBNtND1NGqtQR0uCXc6wAuLxaz2Yk63zLO7WaVrQGhz-i-PGOLEImLliWo506E1p02dw7O39kZ8rPxnRkQflwNxBWDG9cKq2q'),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Kualitas Air', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(color: AppColors.outlineVariant, height: 1),
      ),
    );
  }

  Widget _buildPondSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.grid_view, color: AppColors.primary, size: 20),
          const SizedBox(width: AppSpacing.sm),
          Text('Kolam Lele 1', style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(width: AppSpacing.sm),
          const Icon(Icons.arrow_drop_down, color: AppColors.onSurface),
        ],
      ),
    );
  }

  Widget _buildRealTimeTelemetry() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Real-time Telemetry', style: AppTypography.headlineSm),
        const SizedBox(height: AppSpacing.md),
        _buildTelemetryCard('pH Level', '7.4', Icons.science, AppColors.primary, 'Optimal', '7.0 - 8.0', 0.74, true),
        const SizedBox(height: AppSpacing.md),
        _buildTelemetryCard('Temperature', '28.5', Icons.thermostat, AppColors.secondary, 'Normal', '26 - 32', 0.65, false, unit: '°C'),
        const SizedBox(height: AppSpacing.md),
        _buildTelemetryCard('Dissolved Oxygen', '4.2', Icons.air, AppColors.error, 'Critical', '> 5.0', 0.42, true, unit: 'mg/L', isWarning: true),
      ],
    );
  }

  Widget _buildTelemetryCard(String title, String value, IconData icon, Color color, String status, String target, double progress, bool isUp, {String? unit, bool isWarning = false}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: isWarning ? AppColors.error : AppColors.outlineVariant),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: AppColors.onSurfaceVariant, size: 20),
                  const SizedBox(width: 8),
                  Text(title.toUpperCase(), style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Icon(isUp ? Icons.arrow_upward : Icons.arrow_downward, size: 12, color: color),
                    const Text(' 0.2', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: AppTypography.dataDisplay.copyWith(color: isWarning ? AppColors.error : AppColors.primary, fontSize: 32)),
              if (unit != null) ...[
                const SizedBox(width: 4),
                Text(unit, style: AppTypography.headlineSm.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.outlineVariant,
            valueColor: AlwaysStoppedAnimation<Color>(isWarning ? AppColors.error : color),
            minHeight: 4,
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Target: $target', style: AppTypography.bodySm.copyWith(color: AppColors.outline)),
              Text(status, style: AppTypography.bodySm.copyWith(color: isWarning ? AppColors.error : color, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _build7DayAnalysis() {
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
              Text('7-Day Analysis', style: AppTypography.headlineSm),
              Text('pH Level', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 150,
            width: double.infinity,
            child: CustomPaint(painter: _ChartPainter()),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((e) => Text(e, style: AppTypography.bodySm.copyWith(fontSize: 10, color: AppColors.outline))).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildParameterThresholds() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            color: AppColors.surfaceContainerLow.withOpacity(0.5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Parameter Thresholds', style: AppTypography.headlineSm),
                Text('Configure automated alert triggers.', style: AppTypography.bodySm),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                _buildThresholdSlider('pH Range', '6.5 - 8.5', 6.5, 8.5),
                const Divider(height: 32),
                _buildThresholdSlider('Temperature Range (°C)', '25 - 32', 25, 32),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(AppRadius.lg)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Notifikasi Otomatis', style: AppTypography.labelMd),
                    Text('Send SMS/Push on breach', style: AppTypography.bodySm.copyWith(fontSize: 10)),
                  ],
                ),
                Switch(value: true, onChanged: (_) {}, activeThumbColor: AppColors.secondary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThresholdSlider(String title, String value, double min, double max) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title.toUpperCase(), style: AppTypography.labelMd),
            Text(value, style: AppTypography.bodySm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  const Text('Min', style: TextStyle(fontSize: 10, color: AppColors.outline)),
                  Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(border: Border.all(color: AppColors.outlineVariant), borderRadius: BorderRadius.circular(4)),
                    child: Text(min.toString(), style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                children: [
                  const Text('Max', style: TextStyle(fontSize: 10, color: AppColors.outline)),
                  Container(
                    width: double.infinity,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(border: Border.all(color: AppColors.outlineVariant), borderRadius: BorderRadius.circular(4)),
                    child: Text(max.toString(), style: const TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = 2;
    final gridPaint = Paint()..color = AppColors.surfaceContainer..strokeWidth = 0.5;
    for (var i = 1; i <= 3; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    paint.color = AppColors.primary;
    final path = Path()..moveTo(0, size.height * 0.5);
    path.quadraticBezierTo(size.width * 0.2, size.height * 0.3, size.width * 0.4, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.6, size.height * 0.8, size.width * 0.8, size.height * 0.4);
    path.lineTo(size.width, size.height * 0.5);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
