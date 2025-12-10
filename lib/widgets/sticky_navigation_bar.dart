import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../pages/about_page.dart';
import '../pages/anonymous_report_form_page.dart';
import '../pages/anonymous_report_tracker_page.dart';
import '../pages/contact_crisis_support_page.dart';
import '../pages/terms_condition_page.dart';

class StickyNavigationBar extends StatelessWidget {
  final Widget child;
  final VoidCallback? onMenuPressed;

  const StickyNavigationBar({
    super.key,
    required this.child,
    this.onMenuPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 800;

    return CustomScrollView(
      slivers: [
        // Navigation Bar (pinned)
        SliverPersistentHeader(
          pinned: true,
          delegate: _NavigationBarDelegate(
            child: _buildNavigationBar(context, isWeb),
          ),
        ),
        // Content
        SliverToBoxAdapter(child: child),
      ],
    );
  }

  Widget _buildNavigationBar(BuildContext context, bool isWeb) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isWeb ? 48 : 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F4F8), // Light blue background
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.skyBlue, AppTheme.mediumBlue],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.school, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap:
                    () => Navigator.of(
                      context,
                    ).popUntil((route) => route.isFirst),
                child: const Text(
                  'FCU Guidance',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.deepBlue,
                  ),
                ),
              ),
            ],
          ),

          // Navigation Links (centered)
          if (isWeb)
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildNavLink(
                    context,
                    'About',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutPage()),
                    ),
                  ),
                  _buildNavLinkDivider(),
                  _buildNavLink(
                    context,
                    'Anonymous Report',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnonymousReportFormPage(),
                      ),
                    ),
                  ),
                  _buildNavLinkDivider(),
                  _buildNavLink(
                    context,
                    'Report Tracker',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnonymousReportTrackerPage(),
                      ),
                    ),
                  ),
                  _buildNavLinkDivider(),
                  _buildNavLink(
                    context,
                    'Contact Support',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactCrisisSupportPage(),
                      ),
                    ),
                  ),
                  _buildNavLinkDivider(),
                  _buildNavLink(
                    context,
                    'Terms and Conditions',
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TermsConditionPage(),
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: AppTheme.deepBlue),
              onPressed: onMenuPressed ?? () => _showMobileMenu(context),
            ),

          // Login button
          if (isWeb)
            ElevatedButton(
              onPressed: () => context.go('/login'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.skyBlue, // Blue color
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Login',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'sans-serif',
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavLink(BuildContext context, String text, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.deepBlue,
              fontFamily: 'sans-serif',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavLinkDivider() {
    return Container(
      width: 1,
      height: 16,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      color: AppTheme.darkGray.withValues(alpha: 0.3),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (context) => Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: const Text('About'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AboutPage()),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.report_outlined),
                  title: const Text('Anonymous Report Form'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnonymousReportFormPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.login),
                  title: const Text('Login'),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/login');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.track_changes_outlined),
                  title: const Text('Anonymous Report Tracker'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AnonymousReportTrackerPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.support_agent),
                  title: const Text('Contact / Crisis Support'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ContactCrisisSupportPage(),
                      ),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: const Text('Terms & Condition'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TermsConditionPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
    );
  }
}

// Delegate for pinned navigation bar
class _NavigationBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _NavigationBarDelegate({required this.child});

  @override
  double get minExtent => 72;

  @override
  double get maxExtent => 72;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return child;
  }

  @override
  bool shouldRebuild(covariant _NavigationBarDelegate oldDelegate) {
    return oldDelegate.child != child;
  }
}
