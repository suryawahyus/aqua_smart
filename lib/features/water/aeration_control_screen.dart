import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/widgets/app_bottom_nav.dart';

class AerationControlScreen extends StatefulWidget {
  const AerationControlScreen({super.key});

  @override
  State<AerationControlScreen> createState() => _AerationControlScreenState();
}

class _AerationControlScreenState extends State<AerationControlScreen> {
  final int _currentIndex = 1;
  bool _isManualMode = true;
  bool _isAerationOn = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          children: [
            _buildStatusCard(),
            const SizedBox(height: AppSpacing.lg),
            _buildModeControl(),
            const SizedBox(height: AppSpacing.lg),
            _buildAutoSettings(),
            const SizedBox(height: AppSpacing.lg),
            _buildScheduling(),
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
          Text('Kontrol Aerasi', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.05), blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('STATUS SAAT INI', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
                  Text(_isAerationOn ? 'Sistem Berjalan' : 'Sistem Berhenti', style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: _isAerationOn ? AppColors.secondaryContainer.withOpacity(0.3) : AppColors.surfaceContainerHigh, borderRadius: BorderRadius.circular(AppRadius.full)),
                child: Row(
                  children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: _isAerationOn ? AppColors.secondary : AppColors.outline, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Text(_isAerationOn ? 'Aktif' : 'Nonaktif', style: AppTypography.labelMd.copyWith(color: _isAerationOn ? AppColors.onSecondaryContainer : AppColors.outline)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 200,
                height: 200,
                child: CircularProgressIndicator(
                  value: _isAerationOn ? 0.75 : 0,
                  strokeWidth: 8,
                  backgroundColor: AppColors.surfaceContainerHigh,
                  valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                ),
              ),
              Column(
                children: [
                  const Icon(Icons.air, size: 48, color: AppColors.primary),
                  Text(_isAerationOn ? 'ON' : 'OFF', style: AppTypography.dataDisplay.copyWith(color: AppColors.primary)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 32),
          Switch(
            value: _isAerationOn,
            onChanged: (val) => setState(() => _isAerationOn = val),
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildModeControl() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
      child: Row(
        children: [
          Expanded(child: _buildModeButton('Manual', _isManualMode, () => setState(() => _isManualMode = true))),
          Expanded(child: _buildModeButton('Otomatis', !_isManualMode, () => setState(() => _isManualMode = false))),
        ],
      ),
    );
  }

  Widget _buildModeButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? AppColors.surfaceContainerLowest : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          boxShadow: isActive ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4)] : null,
        ),
        child: Center(child: Text(label, style: AppTypography.labelMd.copyWith(color: isActive ? AppColors.primary : AppColors.outline))),
      ),
    );
  }

  Widget _buildAutoSettings() {
    return Opacity(
      opacity: _isManualMode ? 0.5 : 1.0,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Ambangi Batas DO', style: AppTypography.headlineSm.copyWith(fontSize: 18)),
                const Icon(Icons.settings, color: AppColors.outline),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Aerasi akan aktif secara otomatis berdasarkan kadar oksigen terlarut.', style: TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Target Minimum DO', style: TextStyle(fontSize: 12)),
                      Text('5.0 mg/L', style: AppTypography.headlineSm.copyWith(color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const LinearProgressIndicator(value: 0.5, backgroundColor: AppColors.outlineVariant, valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary), minHeight: 8),
                  const SizedBox(height: 16),
                  const Text('"Aktifkan jika DO < 5.0 mg/L"', style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic, color: AppColors.outline)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScheduling() {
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
              Text('Penjadwalan', style: AppTypography.headlineSm.copyWith(fontSize: 18)),
              const Icon(Icons.add_circle, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.1), borderRadius: BorderRadius.circular(AppRadius.defaultRadius), border: Border.all(color: AppColors.primaryContainer.withOpacity(0.2))),
            child: Row(
              children: [
                Container(width: 48, height: 48, decoration: BoxDecoration(color: AppColors.primaryContainer, borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.schedule, color: Colors.white)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Dini Hari', style: AppTypography.labelMd.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                      const Text('02:00 - 05:00 Pagi', style: TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
                Switch(value: true, onChanged: (_) {}, activeThumbColor: AppColors.secondary),
              ],
            ),
          ),
        ],
      ),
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
          Text('Log Aktivitas', style: AppTypography.headlineSm.copyWith(fontSize: 18)),
          const SizedBox(height: 16),
          _buildLogEntry('Aerasi aktif selama 3 jam', 'Tadi malam, 02:00 - 05:00', 'Otomatis', AppColors.secondary),
          const Divider(height: 24),
          _buildLogEntry('Aerasi aktif selama 45 mnt', 'Kemarin, 14:15 - 15:00', 'Manual', AppColors.outlineVariant),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(side: BorderSide(color: AppColors.primaryContainer.withOpacity(0.5))), child: const Text('Lihat Semua Riwayat')),
          ),
        ],
      ),
    );
  }

  Widget _buildLogEntry(String title, String time, String mode, Color accent) {
    return Row(
      children: [
        Container(width: 4, height: 32, decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.labelMd.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
              Text(time, style: const TextStyle(fontSize: 10, color: AppColors.outline)),
            ],
          ),
        ),
        Text(mode, style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
      ],
    );
  }
}
