import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../utils/animations.dart';
import '../../widgets/dashboard_card.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;
    final isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      body: Container(
        decoration: AppTheme.blueGradientDecoration,
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome, ${user?.fullName ?? 'Student'}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Student Dashboard',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.logout, color: Colors.white),
                      onPressed: () async {
                        await authProvider.signOut();
                        if (context.mounted) {
                          context.go('/');
                        }
                      },
                    ),
                  ],
                ),
              ),

              // Dashboard Content
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppTheme.lightGray,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(32),
                      topRight: Radius.circular(32),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child:
                        isWeb
                            ? _buildWebLayout(context)
                            : _buildMobileLayout(context),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWebLayout(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      childAspectRatio: 1.1,
      children: [
        DashboardCard(
          title: 'Submit Report',
          icon: Icons.report_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showSubmitReport(context),
        ).fadeInSlideUp(delay: 0.ms),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.mediumBlue,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 100.ms),
        DashboardCard(
          title: 'View Report Status',
          icon: Icons.visibility_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showReportStatus(context),
        ).fadeInSlideUp(delay: 200.ms),
        DashboardCard(
          title: 'Request Counseling',
          icon: Icons.psychology_outlined,
          color: AppTheme.warningOrange,
          onTap: () => _showRequestCounseling(context),
        ).fadeInSlideUp(delay: 300.ms),
        DashboardCard(
          title: 'View Counseling Status',
          icon: Icons.track_changes_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showCounselingStatus(context),
        ).fadeInSlideUp(delay: 400.ms),
        DashboardCard(
          title: 'Help/Support',
          icon: Icons.help_outline,
          color: AppTheme.errorRed,
          onTap: () => _showHelp(context),
        ).fadeInSlideUp(delay: 500.ms),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 600.ms),
        DashboardCard(
          title: 'Guidance Resources',
          icon: Icons.library_books_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showResources(context),
        ).fadeInSlideUp(delay: 700.ms),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        DashboardCard(
          title: 'Submit Report',
          icon: Icons.report_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showSubmitReport(context),
        ).fadeInSlideUp(delay: 0.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.mediumBlue,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 100.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'View Report Status',
          icon: Icons.visibility_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showReportStatus(context),
        ).fadeInSlideUp(delay: 200.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Request Counseling',
          icon: Icons.psychology_outlined,
          color: AppTheme.warningOrange,
          onTap: () => _showRequestCounseling(context),
        ).fadeInSlideUp(delay: 300.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'View Counseling Status',
          icon: Icons.track_changes_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showCounselingStatus(context),
        ).fadeInSlideUp(delay: 400.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Help/Support',
          icon: Icons.help_outline,
          color: AppTheme.errorRed,
          onTap: () => _showHelp(context),
        ).fadeInSlideUp(delay: 500.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 600.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Guidance Resources',
          icon: Icons.library_books_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showResources(context),
        ).fadeInSlideUp(delay: 700.ms),
      ],
    );
  }

  void _showSubmitReport(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Submit Report'),
            content: const Text(
              'Report submission form will be implemented here.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showProfile(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Profile Management'),
            content: const Text('Profile management will be implemented here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showReportStatus(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Report Status'),
            content: const Text('Report status view will be implemented here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showRequestCounseling(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Request Counseling'),
            content: const Text(
              'Counseling request form will be implemented here.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showCounselingStatus(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Counseling Status'),
            content: const Text(
              'Counseling status view will be implemented here.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showHelp(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Help & Support'),
            content: const Text(
              'Help and support information will be displayed here.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showNotifications(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Notifications'),
            content: const Text('Notifications list will be implemented here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showResources(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Guidance Resources'),
            content: const Text(
              'Guidance resources library will be implemented here.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }
}
