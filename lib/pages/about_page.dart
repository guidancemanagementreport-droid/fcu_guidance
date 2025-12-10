import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/sticky_navigation_bar.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
                'About FCU Guidance Management System',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'The Guidance Management System for FCU Guidance Office provides a comprehensive platform for managing student reports, counseling requests, and guidance resources.',
                style: TextStyle(
                  fontSize: 16,
                  color: AppTheme.darkGray,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Our Mission',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'To provide a secure, efficient, and user-friendly platform that supports students, teachers, counselors, and administrators in managing guidance-related activities and ensuring student well-being.',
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
