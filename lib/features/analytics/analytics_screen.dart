import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  final int _currentIndex = 4; // "Analytics" tab
  int _selectedTimeRange = 1; // 0 for 7 Days, 1 for 30 Days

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
            _buildTimeSelector(),
            const SizedBox(height: AppSpacing.lg),
            _buildSummaryCards(),
            const SizedBox(height: AppSpacing.lg),
            _buildTrendChart(),
            const SizedBox(height: AppSpacing.lg),
            _buildAIInsights(),
            const SizedBox(height: AppSpacing.lg),
            _buildExportAction(),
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
          if (index == 4) Navigator.of(context).pushReplacementNamed('/analytics');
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
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuC8SQHre7QWd33u30k1umJZ1AAdmJzIQAbbOSHJIKqAQcKN1--ga5oo8UOp8ICJyHKeHTm9UjipKxSKBF8UDLvDOQ4eQ3Q9PmVSzcjf-BVdgh4PLl13eJYyd-eN9moLRd4r0wn24Wr2OI40lFybF7AJFqYm1crSCv2h7HtSjWqc4bR8bwJ3GyDjcpTk2Zzrjm0E_TMHuNEWV0Th8-IEfCQi09z3Ishz5sCX62J9dTOoPNxQ1facsbFNqmr3DmCtSZio4Rs4wXxWvbqc'),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Analisis', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: AppColors.primary),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildTimeSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildTimeButton('7 Hari', _selectedTimeRange == 0, () => setState(() => _selectedTimeRange = 0)),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _buildTimeButton('30 Hari', _selectedTimeRange == 1, () => setState(() => _selectedTimeRange = 1)),
        ),
      ],
    );
  }

  Widget _buildTimeButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.surfaceContainerLow : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
          border: Border.all(color: isActive ? AppColors.primary : AppColors.outlineVariant, width: isActive ? 2 : 1),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTypography.labelMd.copyWith(
              color: isActive ? AppColors.primary : AppColors.onSurfaceVariant,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildMetricCard('Total Feeding (kg)', '1,245', Icons.set_meal, AppColors.secondary, '+5% vs last month')),
            const SizedBox(width: AppSpacing.cardGap),
            Expanded(child: _buildMetricCard('Uptime (%)', '99.8', Icons.power, AppColors.outline, 'Sistem Stabil')),
          ],
        ),
        const SizedBox(height: AppSpacing.cardGap),
        _buildMetricCard('Jml Alert Kritis', '3', Icons.warning, AppColors.error, 'Perlu penanganan segera', isFullWidth: true),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color color, String footer, {bool isFullWidth = false}) {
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color == AppColors.error ? AppColors.error : AppColors.primary),
              const SizedBox(width: 8),
              Text(title, style: AppTypography.labelMd.copyWith(color: color == AppColors.error ? AppColors.error : AppColors.primary, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 8),
          Text(value, style: AppTypography.dataDisplay.copyWith(fontSize: 32)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(color == AppColors.error ? Icons.info_outline : (color == AppColors.secondary ? Icons.trending_up : Icons.check_circle), size: 14, color: color),
              const SizedBox(width: 4),
              Expanded(child: Text(footer, style: TextStyle(fontSize: 10, color: color), overflow: TextOverflow.ellipsis)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrendChart() {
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
              Text('Trend pH Air', style: AppTypography.headlineSm),
              const Icon(Icons.more_horiz, color: AppColors.outline),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            height: 150,
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
            child: CustomPaint(painter: _BarChartPainter()),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('1', style: TextStyle(fontSize: 10, color: AppColors.outline)),
              Text('15', style: TextStyle(fontSize: 10, color: AppColors.outline)),
              Text('30', style: TextStyle(fontSize: 10, color: AppColors.outline)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAIInsights() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.surfaceContainerLow, AppColors.surfaceContainer],
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.psychology, color: AppColors.secondary),
              const SizedBox(width: 8),
              Text('Analisa AI', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '"Performa kolam stabil, tingkatkan dosis pakan sore hari untuk memaksimalkan pertumbuhan mengingat tren suhu yang sedang naik."',
            style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.bolt, size: 18),
            label: const Text('Terapkan Saran AI'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExportAction() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.picture_as_pdf, size: 18),
        label: const Text('Export PDF'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          side: const BorderSide(color: AppColors.outline),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
          foregroundColor: AppColors.primary,
        ),
      ),
    );
  }
}

class _BarChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.primaryFixedDim.withOpacity(0.8);
    final activePaint = Paint()..color = AppColors.primary;
    
    final double barWidth = size.width / 15;
    final double spacing = (size.width - (barWidth * 7)) / 8;

    final heights = [0.6, 0.65, 0.7, 0.72, 0.68, 0.64, 0.75];

    for (var i = 0; i < heights.length; i++) {
      final rect = Rect.fromLTWH(
        spacing + i * (barWidth + spacing),
        size.height * (1 - heights[i]),
        barWidth,
        size.height * heights[i],
      );
      canvas.drawRRect(RRect.fromRectAndCorners(rect, topLeft: const Radius.circular(2), topRight: const Radius.circular(2)), i == 6 ? activePaint : paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
