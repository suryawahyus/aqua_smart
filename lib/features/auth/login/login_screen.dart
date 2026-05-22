import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/constants/app_spacing.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left Side: Branding and Visual (Desktop only simulation)
          if (MediaQuery.of(context).size.width > 800)
            Expanded(
              flex: 3,
              child: Container(
                color: AppColors.primary,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.2,
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuDhkHHH6Xuo6xU6gpF513inecjkaNoyfrxDQEkpsr3z1gEkbe0BPoYUBoKHQePAe6qaJ8rC-Bqr-BEPqVhftUgQmQE0Q5YBvTwKp-NpnJgaLwoyXYQr30VRNuevZHkNx0Lh6BvbqUz2ML8NmVJiueDpj_1uLOynZPC-lKU5tsQQkYIDV7fJFDSebivF0Z9qCwriDeXlQAXTAZLboLPvNtW_S_NFXBsFKxYsvk3CSKcBVAjHdqv17R1z6eTKvlDMetyFOqjD-9VKJ6X3',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.primary.withOpacity(0.4), AppColors.primary],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.waves, size: 48, color: AppColors.primaryFixedDim),
                              const SizedBox(width: AppSpacing.sm),
                              Text('Aquaculture Command', style: AppTypography.headlineLg.copyWith(color: AppColors.primaryFixed)),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'Precision Monitoring for the Future of Fisheries.',
                            style: AppTypography.headlineSm.copyWith(color: AppColors.surfaceVariant),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.sm),
                            decoration: BoxDecoration(
                              color: AppColors.onPrimaryFixedVariant,
                              borderRadius: BorderRadius.circular(AppRadius.defaultRadius),
                              border: Border.all(color: AppColors.outline.withOpacity(0.2)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.security, color: AppColors.secondaryFixed, size: 20),
                                const SizedBox(width: AppSpacing.sm),
                                Text('Enterprise-Grade Data Protection Active', style: AppTypography.labelMd.copyWith(color: AppColors.surfaceBright)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          
          // Right Side: Login Form
          Expanded(
            flex: 2,
            child: Container(
              color: AppColors.surface,
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.containerPadding),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Mobile Brand Header
                      if (MediaQuery.of(context).size.width <= 800) ...[
                        const Icon(Icons.waves, size: 40, color: AppColors.primary),
                        const SizedBox(height: AppSpacing.xs),
                        Text('Aquaculture Command', style: AppTypography.headlineMd.copyWith(color: AppColors.primary)),
                        const SizedBox(height: AppSpacing.xl),
                      ],
                      
                      _buildLoginForm(),
                      
                      const SizedBox(height: AppSpacing.lg),
                      Text('© 2024 Aquaculture Command. All rights reserved.', style: AppTypography.bodySm.copyWith(color: AppColors.outline)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginForm() {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 440),
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF003354).withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome Back', style: AppTypography.headlineMd.copyWith(color: AppColors.onSurface)),
          const SizedBox(height: AppSpacing.xs),
          Text('Access your command dashboard to monitor pond metrics.', style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.lg),
          
          // Email Field
          Text('EMAIL ADDRESS', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.mail_outline, color: AppColors.outline),
              hintText: 'manager@aqua-command.com',
              fillColor: AppColors.surfaceContainerLow,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          
          // Password Field
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('PASSWORD', style: AppTypography.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
              TextButton(
                onPressed: () {},
                child: Text('Forgot Password?', style: AppTypography.labelMd.copyWith(color: AppColors.primary)),
              ),
            ],
          ),
          TextField(
            obscureText: !_isPasswordVisible,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline, color: AppColors.outline),
              suffixIcon: IconButton(
                icon: Icon(_isPasswordVisible ? Icons.visibility_off : Icons.visibility, color: AppColors.outline),
                onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
              ),
              hintText: '••••••••',
              fillColor: AppColors.surfaceContainerLow,
              filled: true,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius), borderSide: BorderSide.none),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          
          // Login Button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed('/dashboard');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.defaultRadius)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Login', style: AppTypography.headlineSm.copyWith(color: AppColors.onPrimary, fontSize: 18)),
                  const SizedBox(width: AppSpacing.xs),
                  const Icon(Icons.arrow_forward, size: 20),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Text('OR CONTINUE WITH', style: AppTypography.labelMd.copyWith(color: AppColors.outline)),
              ),
              const Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          
          // Social Login
          SizedBox(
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
                  const SizedBox(width: AppSpacing.xs),
                  Text('Sign in with Google', style: AppTypography.bodyMd.copyWith(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account? ", style: AppTypography.bodySm.copyWith(color: AppColors.onSurfaceVariant)),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushNamed('/register');
                  },
                  child: Text('Create an Account', style: AppTypography.bodySm.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
