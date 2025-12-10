import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/sticky_navigation_bar.dart';

class TermsConditionPage extends StatelessWidget {
  const TermsConditionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StickyNavigationBar(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Terms & Conditions',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'By using this system, you agree to maintain confidentiality and use the platform responsibly. All reports are handled with discretion and in accordance with school policies.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.darkGray,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'User Responsibilities',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '• Maintain confidentiality of all information\n'
                '• Use the platform only for legitimate purposes\n'
                '• Report any misuse or security concerns immediately\n'
                '• Follow all school policies and guidelines',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.darkGray,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Privacy & Security',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'All data is encrypted and stored securely. Anonymous reports maintain complete confidentiality. User information is protected in accordance with privacy laws and school policies.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.darkGray,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
