import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/constants/app_spacing.dart';

class PairDeviceScreen extends StatefulWidget {
  const PairDeviceScreen({super.key});

  @override
  State<PairDeviceScreen> createState() => _PairDeviceScreenState();
}

class _PairDeviceScreenState extends State<PairDeviceScreen> {
  final TextEditingController _deviceIdController = TextEditingController();
  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _deviceIdController.addListener(() {
      setState(() {
        _isButtonEnabled = _deviceIdController.text.trim().length >= 4;
      });
    });
  }

  @override
  void dispose() {
    _deviceIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.containerPadding),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: AppSpacing.lg),
                _buildQRScannerSim(),
                const SizedBox(height: AppSpacing.lg),
                _buildManualEntry(),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomAction(),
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
      title: Text('Pair Device', style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
      actions: [
        IconButton(
          icon: const Icon(Icons.help_outline, color: AppColors.primary),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Pair New Device', style: AppTypography.headlineMd),
        const SizedBox(height: 4),
        Text(
          'Scan the QR code on your ESP32 controller or enter the Device ID manually.',
          style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildQRScannerSim() {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          image: const DecorationImage(
            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCYFE719it7tnEeh39vInroPwtIX6POv3Kpt27xJKt9G_FvMVWMNqCk0V1QnRTsS8jZlY0ea-aSI97YszjG-E-ozSiHg3HPRKVrI59Es1Trek-2WC23Ms2iF7uLY1kTRn26Ep70FrwPDO6qVRd5Ji9B7kbgqIBDQHZ41Gum2bicGKaaq7_l2DndZhGIttjqgAPeeikzXH9JqHAKeepf4zz5SqceBdM5JwrTOo4wAEeOctLHtxPUAUzO7FpmFmLmZREucsSvA-766W0y'),
            fit: BoxFit.cover,
            opacity: 0.6,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            _buildBrackets(),
            Positioned(
              top: 100,
              left: 40,
              right: 40,
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Colors.transparent, AppColors.secondaryContainer, Colors.transparent]),
                  boxShadow: [BoxShadow(color: AppColors.secondaryContainer.withOpacity(0.5), blurRadius: 8)],
                ),
              ),
            ),
            Positioned(
              bottom: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(AppRadius.full)),
                child: Text('ALIGNED TO QR CODE', style: AppTypography.labelMd.copyWith(color: AppColors.secondaryFixed)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBrackets() {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        children: [
          _buildCorner(top: 0, left: 0),
          _buildCorner(top: 0, right: 0, isRight: true),
          _buildCorner(bottom: 0, left: 0, isBottom: true),
          _buildCorner(bottom: 0, right: 0, isBottom: true, isRight: true),
        ],
      ),
    );
  }

  Widget _buildCorner({double? top, double? left, double? right, double? bottom, bool isRight = false, bool isBottom = false}) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border(
            top: top != null ? const BorderSide(color: AppColors.secondaryContainer, width: 4) : BorderSide.none,
            left: left != null ? const BorderSide(color: AppColors.secondaryContainer, width: 4) : BorderSide.none,
            right: right != null ? const BorderSide(color: AppColors.secondaryContainer, width: 4) : BorderSide.none,
            bottom: bottom != null ? const BorderSide(color: AppColors.secondaryContainer, width: 4) : BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildManualEntry() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text('OR'),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('MANUAL DEVICE ID', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 8),
        TextField(
          controller: _deviceIdController,
          decoration: InputDecoration(
            hintText: 'e.g. ESP32-POND-0042',
            suffixIcon: const Icon(Icons.qr_code_scanner, color: AppColors.outline),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
            filled: true,
            fillColor: AppColors.surfaceContainerLowest,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.info_outline, size: 16, color: AppColors.onSurfaceVariant),
            const SizedBox(width: 4),
            Text('Found on the side panel label or manual.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomAction() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.containerPadding),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: _isButtonEnabled ? () => Navigator.pushNamed(context, '/device-setup') : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppColors.outlineVariant,
              disabledForegroundColor: AppColors.onSurfaceVariant,
              shape: const StadiumBorder(),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Identify Device', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
