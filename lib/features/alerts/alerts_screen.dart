import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final int _currentIndex = 3; // "Alerts" tab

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
            _buildHeader(),
            const SizedBox(height: AppSpacing.lg),
            _buildAlertList(),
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
      scrolledUnderElevation: 0,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuC8co7TFIkn9HmnfONll9yQmWygKUE-rfnT_z4Z9MwudyGqkk5ex4W8urqFhpPWO_MvljUezR7kCtP6nRXUYr8RPmaXveRrI2wpDpwb7kmn1vzGeTnUXsHhQaszb2kwwYE3o8izwr3MJfqDhSkVm5vAuxmQZZN7kDojtAxdZnIacccnXyG-sOB1OXYYHtbpjvmYXXH8lWEdfmOq9KIozCoWCKE701lGWKG2Q6hH8RWNNqYGjk8QCuLlLVi2MSf8l_vQ0GaWOTAC-8DV'),
          ),
          const SizedBox(width: AppSpacing.sm),
          Text('Notifikasi', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications, color: AppColors.primary),
          onPressed: () {},
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(color: AppColors.outlineVariant, height: 1),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Recent Alerts', style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
        TextButton(
          onPressed: () {},
          child: Text('Atur Preferensi Push', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
        ),
      ],
    );
  }

  Widget _buildAlertList() {
    return Column(
      children: [
        _buildAlertCard(
          level: 'CRITICAL',
          message: 'Low Oxygen detected in Pond 1!',
          time: 'Just now',
          color: AppColors.error,
          icon: Icons.error_outline,
          actions: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Panduan Penanganan', style: TextStyle(fontSize: 12)),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                shape: const StadiumBorder(),
                side: const BorderSide(color: AppColors.primary),
                foregroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Dismiss', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        _buildAlertCard(
          level: 'WARNING',
          message: 'Feeder stock below 20% in Silo 3',
          time: '10m ago',
          color: AppColors.tertiaryContainer,
          icon: Icons.warning_amber_rounded,
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.full),
                child: const LinearProgressIndicator(
                  value: 0.18,
                  backgroundColor: AppColors.surfaceContainer,
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.tertiaryContainer),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _buildAlertCard(
          level: 'INFO',
          message: 'Weekly Water Quality Report Generated',
          time: '1h ago',
          color: AppColors.primary,
          icon: Icons.info_outline,
          actions: [
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero),
              child: Text('View Report', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAlertCard({
    required String level,
    required String message,
    required String time,
    required Color color,
    required IconData icon,
    Widget? content,
    List<Widget>? actions,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B4A75).withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 4, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(icon, size: 16, color: color),
                          const SizedBox(width: 4),
                          Text(level, style: AppTypography.labelMd.copyWith(color: color)),
                        ],
                      ),
                      Text(time, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(message, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.w600)),
                  if (content != null) content,
                  if (actions != null) ...[
                    const SizedBox(height: 12),
                    Row(children: actions),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
