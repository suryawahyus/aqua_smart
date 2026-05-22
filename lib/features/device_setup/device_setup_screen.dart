import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class DeviceSetupScreen extends StatefulWidget {
  const DeviceSetupScreen({super.key});

  @override
  State<DeviceSetupScreen> createState() => _DeviceSetupScreenState();
}

class _DeviceSetupScreenState extends State<DeviceSetupScreen> {
  final List<String> _ponds = ['Main Pond A', 'Nursery B', 'Quarantine 1', 'Shrimp Tank 4', 'Experimental Z', 'Overflow Tank'];
  final Set<int> _selectedPonds = {0};
  bool _isTesting = false;
  bool _testSuccess = false;

  void _togglePond(int index) {
    setState(() {
      if (_selectedPonds.contains(index)) {
        _selectedPonds.remove(index);
      } else {
        _selectedPonds.add(index);
      }
    });
  }

  Future<void> _startTest() async {
    setState(() {
      _isTesting = true;
      _testSuccess = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isTesting = false;
      _testSuccess = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSuccessBanner(),
            const SizedBox(height: AppSpacing.lg),
            _buildPondAssignment(),
            const SizedBox(height: AppSpacing.lg),
            _buildConnectionTest(),
            const SizedBox(height: 120),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomActions(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text('Device Setup', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
      actions: [
        IconButton(icon: const Icon(Icons.help_outline, color: AppColors.primary), onPressed: () {}),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(color: AppColors.outlineVariant, height: 1),
      ),
    );
  }

  Widget _buildSuccessBanner() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(color: AppColors.secondaryContainer, shape: BoxShape.circle),
            child: const Icon(Icons.check_circle, color: AppColors.onSecondaryContainer),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('IDENTIFICATION COMPLETE', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
                Text('Device Identified: ESP32-AQ-9821', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPondAssignment() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Assign to Ponds', style: AppTypography.headlineSm),
                Text('Select ponds this device will monitor.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: AppColors.surfaceContainerHigh, borderRadius: BorderRadius.circular(4)),
              child: Text('STEP 2 OF 3', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 2.5,
          ),
          itemCount: _ponds.length,
          itemBuilder: (context, index) {
            final isSelected = _selectedPonds.contains(index);
            return GestureDetector(
              onTap: () => _togglePond(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.secondaryContainer : AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  border: Border.all(color: isSelected ? AppColors.secondary : AppColors.outlineVariant, width: isSelected ? 2 : 1),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(Icons.waves, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_ponds[index], style: AppTypography.bodyMd.copyWith(fontSize: 13), overflow: TextOverflow.ellipsis)),
                    if (isSelected) const Icon(Icons.check, color: AppColors.primary, size: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildConnectionTest() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(color: AppColors.surfaceContainerHighest, shape: BoxShape.circle),
            child: Icon(
              _testSuccess ? Icons.check_circle : Icons.sensors,
              size: 32,
              color: _testSuccess ? AppColors.onSecondaryContainer : AppColors.outline,
            ),
          ),
          const SizedBox(height: 16),
          Text('Hardware Link Verification', style: AppTypography.headlineSm.copyWith(fontSize: 18)),
          const SizedBox(height: 4),
          Text(
            _testSuccess ? 'Stable Connection Established' : 'Check signal strength and data transmission before finalizing.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: _testSuccess ? AppColors.secondary : AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: 24),
          if (!_testSuccess)
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _isTesting ? null : _startTest,
                icon: _isTesting ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.sync),
                label: Text(_isTesting ? 'Pinging...' : 'Test Connection'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  shape: const StadiumBorder(),
                ),
              ),
            )
          else
            _buildTestSuccessPanel(),
        ],
      ),
    );
  }

  Widget _buildTestSuccessPanel() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
        border: Border.all(color: AppColors.secondary.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.signal_cellular_alt, color: AppColors.secondary, size: 16),
                  const SizedBox(width: 8),
                  Text('SIGNAL STRENGTH: EXCELLENT (-42 dBm)', style: AppTypography.labelMd.copyWith(fontSize: 10)),
                ],
              ),
              const Text('100%', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Ready for data transmission', style: TextStyle(color: AppColors.secondary, fontSize: 10)),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActions() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  side: const BorderSide(color: AppColors.outline),
                  shape: const StadiumBorder(),
                ),
                child: const Text('Save Draft', style: TextStyle(color: AppColors.onSurface)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: _testSuccess ? () => Navigator.of(context).pushReplacementNamed('/dashboard') : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppColors.outlineVariant,
                  shape: const StadiumBorder(),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Complete Setup', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward),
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
