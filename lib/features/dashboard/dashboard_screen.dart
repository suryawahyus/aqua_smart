import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  bool _aerasiOn = true;
  bool _pompaOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.containerPadding,
          vertical: AppSpacing.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPondSelector(),
            const SizedBox(height: AppSpacing.lg),
            _buildWelcomeSection(),
            const SizedBox(height: AppSpacing.lg),
            _buildSummaryGrid(),
            const SizedBox(height: AppSpacing.lg),
            _buildSystemStatus(),
            const SizedBox(height: AppSpacing.lg),
            _buildNextFeedingAndAlert(),
            const SizedBox(height: 100), // Space for bottom nav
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
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundImage: const NetworkImage(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAAFIThMwOWTB9PiGkOdTfV5aGqTORmHKGufd-rzzS1YTsue_sF0JbJMnQazWQp2RROJrwF0kTwBDgTw_Y5yP9Yo0tdjDTJvDs6PjmB4SRpVIiZF8cftEf9TC6z90vBw09MP72iLuopeIM94KNpTOYy7jx62QcBLB6lMdkKKRJSv0HeBNtND1NGqtQR0uCXc6wAuLxaz2Yk63zLO7WaVrQGhz-i-PGOLEImLliWo506E1p02dw7O39kZ8rPxnRkQflwNxBWDG9cKq2q',
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'Aquaculture Command',
            style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontSize: 18),
          ),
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

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back,', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
        Text('Pond Manager', style: AppTypography.headlineMd.copyWith(color: AppColors.onSurface)),
      ],
    );
  }

  Widget _buildSummaryGrid() {
    return GridView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.cardGap,
        mainAxisSpacing: AppSpacing.cardGap,
        childAspectRatio: 1.2,
      ),
      children: [
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/water-quality'),
          child: _buildMetricCard('pH Level', '7.2', Icons.science, AppColors.secondary, 'Optimal'),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/water-quality'),
          child: _buildMetricCard('Temperature', '28°C', Icons.thermostat, AppColors.tertiaryContainer, '+0.5°'),
        ),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/water-level'),
          child: _buildWaterLevelCard(),
        ),
      ],
    );
  }

  Widget _buildMetricCard(String title, String value, IconData icon, Color iconColor, String status) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title.toUpperCase(), style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant, fontSize: 10)),
              Icon(icon, color: iconColor, size: 18),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: AppTypography.dataDisplay.copyWith(color: AppColors.primary, fontSize: 28)),
              Row(
                children: [
                  Icon(status == 'Optimal' ? Icons.check_circle : Icons.trending_up, color: iconColor, size: 12),
                  const SizedBox(width: 4),
                  Text(status, style: AppTypography.bodySm.copyWith(color: iconColor, fontSize: 10)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWaterLevelCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('WATER LEVEL', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant, fontSize: 10)),
              const Icon(Icons.water, color: AppColors.primary, size: 18),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('85%', style: AppTypography.dataDisplay.copyWith(color: AppColors.primary, fontSize: 28)),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.full),
                child: const LinearProgressIndicator(
                  value: 0.85,
                  backgroundColor: AppColors.surfaceContainerHigh,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 2),
              Text('Normal', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant, fontSize: 10)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSystemStatus() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('System Status', style: AppTypography.headlineSm.copyWith(color: AppColors.onSurface)),
        const SizedBox(height: AppSpacing.md),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/aeration-control'),
          child: _buildStatusItem('Aerasi', _aerasiOn, Icons.air, AppColors.secondaryContainer, (val) => setState(() => _aerasiOn = val)),
        ),
        const SizedBox(height: AppSpacing.md),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/water-level'),
          child: _buildStatusItem('Pompa', _pompaOn, Icons.water_damage, AppColors.surfaceContainerHigh, (val) => setState(() => _pompaOn = val)),
        ),
        const SizedBox(height: AppSpacing.md),
        GestureDetector(
          onTap: () => Navigator.of(context).pushNamed('/auto-feeder'),
          child: _buildStatusItem('Feeder', true, Icons.set_meal, AppColors.primaryContainer, null, statusText: 'Ready'),
        ),
      ],
    );
  }

  Widget _buildStatusItem(String title, bool isOn, IconData icon, Color iconBg, Function(bool)? onToggle, {String? statusText}) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
                child: Icon(icon, color: isOn ? AppColors.primary : AppColors.onSurfaceVariant, size: 20),
              ),
              const SizedBox(width: AppSpacing.sm),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title.toUpperCase(), style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant, fontSize: 10)),
                  Text(statusText ?? (isOn ? 'On' : 'Off'), style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
          if (onToggle != null)
            Switch(
              value: isOn,
              onChanged: onToggle,
              activeThumbColor: AppColors.secondary,
            ),
        ],
      ),
    );
  }

  Widget _buildNextFeedingAndAlert() {
    return Column(
      children: [
        _buildNextFeedingCard(),
        const SizedBox(height: AppSpacing.cardGap),
        _buildRecentAlertCard(),
      ],
    );
  }

  Widget _buildNextFeedingCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.schedule, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text('Next Feeding', style: AppTypography.headlineSm.copyWith(fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          Text('12:00 PM (Siang)', style: AppTypography.bodyLg.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.full),
            child: const LinearProgressIndicator(
              value: 0.6,
              backgroundColor: AppColors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 4),
          const Align(
            alignment: Alignment.centerRight,
            child: Text('T-Minus 1h 45m', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAlertCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.errorContainer.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.errorContainer),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.warning, color: AppColors.error, size: 20),
              const SizedBox(width: 8),
              Text('Recent Alert', style: AppTypography.headlineSm.copyWith(fontSize: 16, color: AppColors.error)),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Warning: pH slightly high in Pond 2.', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          const Text('10 mins ago', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}
