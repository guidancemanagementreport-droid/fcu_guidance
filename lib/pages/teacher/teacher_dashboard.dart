import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../theme/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../utils/animations.dart';
import '../../widgets/dashboard_card.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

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
                            'Welcome, ${user?.fullName ?? 'Teacher'}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Teacher Dashboard',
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
          title: 'Student Reports & Incidents',
          icon: Icons.report_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showReports(context),
        ).fadeInSlideUp(delay: 0.ms),
        DashboardCard(
          title: 'Communication Tools',
          icon: Icons.chat_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showCommunication(context),
        ).fadeInSlideUp(delay: 100.ms),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 200.ms),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.warningOrange,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 300.ms),
        DashboardCard(
          title: 'Monitor Case Program',
          icon: Icons.monitor_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showMonitorCases(context),
        ).fadeInSlideUp(delay: 400.ms),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        DashboardCard(
          title: 'Student Reports & Incidents',
          icon: Icons.report_outlined,
          color: AppTheme.skyBlue,
          onTap: () => _showReports(context),
        ).fadeInSlideUp(delay: 0.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Communication Tools',
          icon: Icons.chat_outlined,
          color: AppTheme.mediumBlue,
          onTap: () => _showCommunication(context),
        ).fadeInSlideUp(delay: 100.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Notifications',
          icon: Icons.notifications_outlined,
          color: AppTheme.successGreen,
          onTap: () => _showNotifications(context),
        ).fadeInSlideUp(delay: 200.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Profile Management',
          icon: Icons.person_outline,
          color: AppTheme.warningOrange,
          onTap: () => _showProfile(context),
        ).fadeInSlideUp(delay: 300.ms),
        const SizedBox(height: 16),
        DashboardCard(
          title: 'Monitor Case Program',
          icon: Icons.monitor_outlined,
          color: AppTheme.infoBlue,
          onTap: () => _showMonitorCases(context),
        ).fadeInSlideUp(delay: 400.ms),
      ],
    );
  }

  void _showReports(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Student Reports & Incidents'),
            content: const Text(
              'Student reports view will be implemented here.',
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

  void _showCommunication(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Communication Tools'),
            content: const Text(
              'Communication tools will be implemented here.',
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

  void _showMonitorCases(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Monitor Case Program'),
            content: const Text('Case monitoring will be implemented here.'),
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
