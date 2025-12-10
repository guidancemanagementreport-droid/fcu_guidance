import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../utils/animations.dart';
import '../../widgets/dashboard_card.dart';

class CounselorDashboard extends StatelessWidget {
  const CounselorDashboard({super.key});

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
                            'Welcome, ${user?.fullName ?? 'Counselor'}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Counselor Dashboard',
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
          title: 'Case Records',
          icon: Icons.folder_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showCaseRecords(context),
        ).fadeInSlideUp(delay: 0.ms),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 100.ms),
        DashboardCard(
          title: 'Student History',
          icon: Icons.history_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showStudentHistory(context),
        ).fadeInSlideUp(delay: 200.ms),
        DashboardCard(
          title: 'Resource Library',
          icon: Icons.library_books_outlined,
          color: AppTheme.warningOrange,
          onTap: () => _showResourceLibrary(context),
        ).fadeInSlideUp(delay: 300.ms),
        DashboardCard(
          title: 'View Statistical Report',
          icon: Icons.analytics_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showStatistics(context),
        ).fadeInSlideUp(delay: 400.ms),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.errorRed,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 500.ms),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        DashboardCard(
          title: 'Case Records',
          icon: Icons.folder_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showCaseRecords(context),
        ).fadeInSlideUp(delay: 0.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 100.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Student History',
          icon: Icons.history_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showStudentHistory(context),
        ).fadeInSlideUp(delay: 200.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Resource Library',
          icon: Icons.library_books_outlined,
          color: AppTheme.warningOrange,
          onTap: () => _showResourceLibrary(context),
        ).fadeInSlideUp(delay: 300.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'View Statistical Report',
          icon: Icons.analytics_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showStatistics(context),
        ).fadeInSlideUp(delay: 400.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.errorRed,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 500.ms),
      ],
    );
  }

  void _showCaseRecords(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Case Records'),
            content: const Text('Case records view will be implemented here.'),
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

  void _showStudentHistory(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Student History'),
            content: const Text(
              'Student history view will be implemented here.',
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

  void _showResourceLibrary(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Resource Library'),
            content: const Text('Resource library will be implemented here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showStatistics(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Statistical Reports'),
            content: const Text(
              'Statistical reports will be implemented here.',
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
}
