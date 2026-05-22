import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class CalibrationFlowScreen extends StatefulWidget {
  const CalibrationFlowScreen({super.key});

  @override
  State<CalibrationFlowScreen> createState() => _CalibrationFlowScreenState();
}

class _CalibrationFlowScreenState extends State<CalibrationFlowScreen> {
  int _currentStep = 0;
  final PageController _pageController = PageController();

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
      _pageController.animateToPage(_currentStep, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.animateToPage(_currentStep, duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          const SizedBox(height: 24),
          _buildProgressStepper(),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStep1Persiapan(),
                _buildStep2Buffer7(),
                _buildStep3Buffer4(),
                _buildStep4Selesai(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _currentStep < 3 ? _buildBottomActions() : null,
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(icon: const Icon(Icons.arrow_back, color: AppColors.primary), onPressed: () => Navigator.pop(context)),
      title: Text('Sensor Calibration', style: AppTypography.headlineSm.copyWith(fontWeight: FontWeight.bold)),
      actions: [IconButton(icon: const Icon(Icons.help_outline, color: AppColors.primary), onPressed: () {})],
    );
  }

  Widget _buildProgressStepper() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.containerPadding),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Calibration Progress', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
              Text('${_currentStep + 1}/4', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(4, (index) {
              final isActive = index <= _currentStep;
              return Expanded(
                child: Container(
                  height: 4,
                  margin: EdgeInsets.only(right: index == 3 ? 0 : 4),
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primary : AppColors.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildStep1Persiapan() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          _buildHeroCard(
            icon: Icons.science,
            title: 'Langkah 1: Persiapan',
            description: 'Bersihkan probe pH dengan air distilasi untuk menghilangkan sisa residu sebelum memulai kalibrasi.',
            extraIcon: Icons.water_drop,
          ),
          const SizedBox(height: 24),
          _buildGuidanceBox('Gunakan tisu lembut untuk mengeringkan probe. Jangan menggosok ujung sensor secara kasar.'),
          const SizedBox(height: 24),
          _buildStatusItem('Status Alat', 'Probe Terdeteksi', Icons.sensors, true),
        ],
      ),
    );
  }

  Widget _buildStep2Buffer7() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          Text('Langkah 2: Buffer pH 7.0', style: AppTypography.headlineMd),
          const SizedBox(height: 8),
          const Text('Celupkan probe ke dalam larutan buffer pH 7.0. Tunggu hingga pembacaan stabil.', textAlign: TextAlign.center),
          const SizedBox(height: 24),
          _buildRealtimeReadingCard('7.02', 'Stabilizing...'),
          const SizedBox(height: 24),
          _buildGuidanceBox('Bilas probe di antara larutan buffer untuk mencegah kontaminasi silang.'),
        ],
      ),
    );
  }

  Widget _buildStep3Buffer4() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          Text('Langkah 3: Buffer pH 4.0', style: AppTypography.headlineMd),
          const SizedBox(height: 8),
          const Text('Bilas probe, kemudian masukkan ke dalam larutan buffer pH 4.0.', textAlign: TextAlign.center),
          const SizedBox(height: 24),
          _buildRealtimeReadingCard('4.01', 'Stabilizing...', isRed: true),
          const SizedBox(height: 24),
          _buildGuidanceBox('Pastikan probe terendam sepenuhnya dan tidak menyentuh dasar wadah.'),
        ],
      ),
    );
  }

  Widget _buildStep4Selesai() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      child: Column(
        children: [
          const SizedBox(height: 32),
          Container(
            width: 80,
            height: 80,
            decoration: const BoxDecoration(color: AppColors.secondaryContainer, shape: BoxShape.circle),
            child: const Icon(Icons.check_circle, color: AppColors.onSecondaryContainer, size: 48),
          ),
          const SizedBox(height: 24),
          Text('Kalibrasi Berhasil', style: AppTypography.headlineMd),
          const Text('Sensor pH siap digunakan kembali.', textAlign: TextAlign.center),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(child: _buildBentoCard('Offset Akhir', '-0.12', 'Optimal Range', Icons.precision_manufacturing)),
              const SizedBox(width: 12),
              Expanded(child: _buildBentoCard('Kesehatan Slope', '98%', 'Kualitas Tinggi', Icons.favorite, color: AppColors.secondary)),
            ],
          ),
          const SizedBox(height: 24),
          _buildSummaryDetails(),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.save),
              label: const Text('Selesai & Simpan'),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard({required IconData icon, required String title, required String description, IconData? extraIcon}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3))),
      child: Column(
        children: [
          Stack(
            children: [
              Container(width: 100, height: 100, decoration: const BoxDecoration(color: AppColors.surfaceContainerHigh, shape: BoxShape.circle), child: Icon(icon, size: 48, color: AppColors.primary)),
              if (extraIcon != null) Positioned(bottom: 0, right: 0, child: Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: AppColors.secondaryContainer, shape: BoxShape.circle), child: Icon(extraIcon, size: 20, color: AppColors.onSecondaryContainer))),
            ],
          ),
          const SizedBox(height: 24),
          Text(title, style: AppTypography.headlineSm),
          const SizedBox(height: 8),
          Text(description, textAlign: TextAlign.center, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildGuidanceBox(String text) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(8), border: const Border(left: BorderSide(color: AppColors.secondary, width: 4))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info, color: AppColors.secondary, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant))),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String label, String value, IconData icon, bool isSuccess) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3))),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: AppColors.primaryFixed, shape: BoxShape.circle), child: const Icon(Icons.check_circle, color: AppColors.primary, size: 20)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(label, style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)), Text(value, style: AppTypography.bodyMd)]),
          ),
          Icon(icon, color: AppColors.secondary),
        ],
      ),
    );
  }

  Widget _buildRealtimeReadingCard(String value, String status, {bool isRed = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16), border: Border.all(color: isRed ? AppColors.primary : AppColors.outlineVariant)),
      child: Column(
        children: [
          Text('PEMBACAAN SAAT INI', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(value, style: AppTypography.dataDisplay.copyWith(color: AppColors.primary)),
              const SizedBox(width: 8),
              Text('pH', style: AppTypography.headlineSm.copyWith(color: AppColors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: AppColors.secondaryContainer.withOpacity(0.5), borderRadius: BorderRadius.circular(AppRadius.full)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [const SizedBox(width: 8, height: 8, child: CircularProgressIndicator(strokeWidth: 2)), const SizedBox(width: 8), Text(status, style: AppTypography.labelMd)]),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoCard(String title, String value, String footer, IconData icon, {Color color = AppColors.primary}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, color: color, size: 14), const SizedBox(width: 4), Text(title.toUpperCase(), style: AppTypography.labelMd.copyWith(fontSize: 10))]),
          const SizedBox(height: 8),
          Text(value, style: AppTypography.dataDisplay.copyWith(color: color, fontSize: 28)),
          Text(footer, style: AppTypography.bodySm.copyWith(fontSize: 10, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }

  Widget _buildSummaryDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.outlineVariant.withOpacity(0.3))),
      child: Column(
        children: [
          _buildDetailRow('Waktu Kalibrasi', '14:02, 24 Okt 2023'),
          const Divider(),
          _buildDetailRow('Titik Referensi', 'pH 4.0, pH 7.0'),
          const Divider(),
          _buildDetailRow('ID Sensor', 'PH-MOD-B230'),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(label, style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant)), Text(value, style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold))]),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: const BoxDecoration(color: AppColors.surfaceContainerLowest, border: Border(top: BorderSide(color: AppColors.outlineVariant))),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(child: OutlinedButton(onPressed: _currentStep == 0 ? () => Navigator.pop(context) : _prevStep, style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16), shape: const StadiumBorder()), child: const Text('Kembali'))),
            const SizedBox(width: 12),
            Expanded(flex: 2, child: ElevatedButton(onPressed: _nextStep, style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16), shape: const StadiumBorder()), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Lanjut'), SizedBox(width: 8), Icon(Icons.arrow_forward)]))),
          ],
        ),
      ),
    );
  }
}
