import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.waves, color: AppColors.primary, size: 24),
            const SizedBox(width: AppSpacing.xs),
            Text(
              'Aquaculture Command',
              style: AppTypography.headlineSm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.containerPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildRegisterCard(),
              const SizedBox(height: AppSpacing.lg),
              _buildSupportingInfo(),
              const SizedBox(height: AppSpacing.xl),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterCard() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 480),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.md),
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
        children: [
          Text('Create Account', style: AppTypography.headlineLg.copyWith(color: AppColors.primary)),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Enter your details to start monitoring your aquatic ecosystems.',
            textAlign: TextAlign.center,
            style: AppTypography.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          _buildTextField('Full Name', Icons.person, 'John Doe'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField('Email Address', Icons.mail_outline, 'john@example.com'),
          const SizedBox(height: AppSpacing.md),
          _buildTextField('Password', Icons.lock_outline, '••••••••', isPassword: true),
          const SizedBox(height: AppSpacing.md),
          _buildTextField('Confirm Password', Icons.security, '••••••••', isPassword: true),
          const SizedBox(height: AppSpacing.lg),
          _buildRegisterButton(),
          const SizedBox(height: AppSpacing.lg),
          _buildDivider(),
          const SizedBox(height: AppSpacing.lg),
          _buildSocialButton(),
          const SizedBox(height: AppSpacing.lg),
          _buildLoginLink(),
        ],
      ),
    );
  }

  Widget _buildTextField(String label, IconData icon, String hint, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: AppSpacing.xs),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: AppColors.outline),
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: const BorderSide(color: AppColors.outlineVariant),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Register', style: AppTypography.headlineSm.copyWith(color: AppColors.onPrimary)),
            const SizedBox(width: AppSpacing.xs),
            const Icon(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text('OR', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }

  Widget _buildSocialButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.outlineVariant),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.g_mobiledata, size: 32, color: AppColors.onSurface),
            const SizedBox(width: AppSpacing.sm),
            Text('Sign up with Google', style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary)),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Already have an account? ', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Text('Login', style: AppTypography.bodySm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSupportingInfo() {
    if (MediaQuery.of(context).size.width < 600) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildInfoItem(Icons.bar_chart, 'Real-time Analytics', 'Precision sensor data at your fingertips.'),
        const SizedBox(width: AppSpacing.md),
        _buildInfoItem(Icons.verified_user, 'Enterprise Security', 'Industry-standard encryption for your farm data.'),
      ],
    );
  }

  Widget _buildInfoItem(IconData icon, String title, String desc) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.secondaryContainer.withOpacity(0.2),
        borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.onSecondaryContainer),
          const SizedBox(height: AppSpacing.xs),
          Text(title, style: AppTypography.labelMd.copyWith(color: AppColors.onSecondaryContainer)),
          const SizedBox(height: 4),
          Text(desc, style: AppTypography.bodySm.copyWith(fontSize: 12, color: AppColors.onSecondaryContainer.withOpacity(0.8))),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        const Divider(),
        const SizedBox(height: AppSpacing.lg),
        Text('© 2024 Aquaculture Command. All rights reserved.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
      ],
    );
  }
}
