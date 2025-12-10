import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../utils/animations.dart';
import 'about_page.dart';
import 'anonymous_report_form_page.dart';
import 'anonymous_report_tracker_page.dart';
import 'contact_crisis_support_page.dart';
import 'terms_condition_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWeb = MediaQuery.of(context).size.width > 800;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Navigation Bar (pinned)
          SliverPersistentHeader(
            pinned: true,
            delegate: _NavigationBarDelegate(
              child: _buildNavigationBar(context, isWeb),
            ),
          ),

          // Hero Section
          SliverToBoxAdapter(
            child: _buildHeroSection(context, isWeb, screenWidth),
          ),

          // Features Section
          SliverToBoxAdapter(child: _buildFeaturesSection(context, isWeb)),

          // Statistics Section
          SliverToBoxAdapter(child: _buildStatisticsSection(context, isWeb)),

          // Footer
          SliverToBoxAdapter(child: _buildFooter(context)),
        ],
      ),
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
              const Text(
                'FCU Guidance',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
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
              onPressed: () => _showMobileMenu(context),
            ),

          // Get a demo button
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
                'Sign In',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'sans-serif',
                ),
              ),
            ),
        ],
      ),
    ).fadeIn();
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

  Widget _buildHeroSection(
    BuildContext context,
    bool isWeb,
    double screenWidth,
  ) {
    return Container(
      decoration: AppTheme.blueGradientDecoration,
      padding: EdgeInsets.symmetric(
        horizontal: isWeb ? 80 : 24,
        vertical: isWeb ? 80 : 48,
      ),
      child:
          isWeb
              ? Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Support your students where they need it most',
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            height: 1.2,
                          ),
                        ).fadeInSlideUp(),
                        const SizedBox(height: 24),
                        const Text(
                          'Drive results 5x faster by meeting students where they are. A comprehensive platform for managing reports, counseling, and guidance resources.',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white70,
                            height: 1.6,
                          ),
                        ).fadeInSlideUp(delay: 200.ms),
                        const SizedBox(height: 40),
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () => context.go('/login'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppTheme.skyBlue,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'See it in action',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            OutlinedButton(
                              onPressed: () => _showAbout(context),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(
                                  color: Colors.white,
                                  width: 2,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Learn more',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ).fadeInSlideUp(delay: 400.ms),
                      ],
                    ),
                  ),
                  const SizedBox(width: 48),
                  // Phone Mockup
                  Container(
                    width: 300,
                    height: 600,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: _buildPhoneMockup(),
                    ),
                  ).fadeInSlideUp(delay: 300.ms),
                ],
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Support your students where they need it most',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ).fadeInSlideUp(),
                  const SizedBox(height: 16),
                  const Text(
                    'Drive results 5x faster by meeting students where they are.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.6,
                    ),
                  ).fadeInSlideUp(delay: 200.ms),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.go('/login'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppTheme.skyBlue,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ).fadeInSlideUp(delay: 400.ms),
                ],
              ),
    );
  }

  Widget _buildPhoneMockup() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Status bar
          Container(
            height: 24,
            color: Colors.grey[100],
            child: const Center(
              child: Text(
                '9:41',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Chat bubbles
          _buildChatBubble('Let\'s take a short quiz!', isUser: false),
          const SizedBox(height: 12),
          _buildChatBubble(
            'The best way to talk about guidance with a student is...',
            isUser: false,
          ),
          const SizedBox(height: 12),
          _buildChatBubble(
            'As a counselor, let\'s walk through a scenario on handling...',
            isUser: false,
          ),
        ],
      ),
    );
  }

  Widget _buildChatBubble(String text, {required bool isUser}) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? AppTheme.skyBlue : AppTheme.lightGray,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isUser ? Colors.white : AppTheme.darkGray,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesSection(BuildContext context, bool isWeb) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: isWeb ? 80 : 24, vertical: 80),
      child: Column(
        children: [
          const Text(
            '+ BENEFITS',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppTheme.skyBlue,
              letterSpacing: 1.2,
            ),
          ).fadeIn(),
          const SizedBox(height: 16),
          Text(
            'Drive results 5x faster by meeting people where they are',
            style: TextStyle(
              fontSize: isWeb ? 40 : 28,
              fontWeight: FontWeight.bold,
              color: AppTheme.deepBlue,
            ),
            textAlign: TextAlign.center,
          ).fadeInSlideUp(delay: 100.ms),
          const SizedBox(height: 60),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.skyBlue,
              borderRadius: BorderRadius.circular(24),
            ),
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                // Tabs
                TabBar(
                  controller: _tabController,
                  indicatorColor: Colors.white,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  tabs: const [
                    Tab(text: 'Quick Access'),
                    Tab(text: 'Secure & Private'),
                    Tab(text: 'Track Progress'),
                  ],
                ),
                const SizedBox(height: 40),
                SizedBox(
                  height: 300,
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildFeatureContent(
                        'Quick Access',
                        'Instantly access all guidance resources and support tools from anywhere.',
                        Icons.speed,
                      ),
                      _buildFeatureContent(
                        'Secure & Private',
                        'Your data is protected with enterprise-grade security and privacy.',
                        Icons.lock,
                      ),
                      _buildFeatureContent(
                        'Track Progress',
                        'Monitor reports, counseling sessions, and student progress in real-time.',
                        Icons.track_changes,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () => context.go('/login'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.skyBlue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Try it now',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ).fadeInSlideUp(delay: 200.ms),
        ],
      ),
    );
  }

  Widget _buildFeatureContent(String title, String description, IconData icon) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 64, color: Colors.white),
        const SizedBox(height: 24),
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          description,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white70,
            height: 1.6,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildStatisticsSection(BuildContext context, bool isWeb) {
    return Container(
      color: AppTheme.lightGray,
      padding: EdgeInsets.symmetric(horizontal: isWeb ? 80 : 24, vertical: 60),
      child:
          isWeb
              ? Row(
                children: [
                  _buildStatCard('92%', 'of students prefer our system', 0),
                  const SizedBox(width: 24),
                  _buildStatCard('+30%', 'confidence lift', 1),
                  const SizedBox(width: 24),
                  _buildStatCard('500+', 'students supported', 2),
                  const SizedBox(width: 24),
                  _buildStatCard('>90%', 'satisfaction rates', 3),
                ],
              )
              : GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.2,
                children: [
                  _buildStatCard('92%', 'of students prefer our system', 0),
                  _buildStatCard('+30%', 'confidence lift', 1),
                  _buildStatCard('500+', 'students supported', 2),
                  _buildStatCard('>90%', 'satisfaction rates', 3),
                ],
              ),
    );
  }

  Widget _buildStatCard(String number, String label, int index) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: AppTheme.skyBlue,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 14, color: AppTheme.darkGray),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).fadeInSlideUp(delay: Duration(milliseconds: index * 100));
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      color: AppTheme.deepBlue,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                        child: const Icon(
                          Icons.school,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'FCU Guidance Office',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Comprehensive guidance management\nfor students and staff',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () => context.go('/login'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.skyBlue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Get Started'),
              ),
            ],
          ),
          const SizedBox(height: 40),
          const Divider(color: Colors.white24),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '© 2024 FCU Guidance Office. All rights reserved.',
                style: TextStyle(fontSize: 12, color: Colors.white60),
              ),
              Row(
                children: [
                  TextButton(
                    onPressed: () => _showTerms(context),
                    child: const Text(
                      'Terms & Conditions',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: () => _showContactSupport(context),
                    child: const Text(
                      'Contact',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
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

  void _showAbout(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('About'),
            content: const Text(
              'The Guidance Management System for FCU Guidance Office provides a comprehensive platform for managing student reports, counseling requests, and guidance resources.',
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

  void _showContactSupport(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Contact / Crisis Support'),
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Emergency: 911'),
                SizedBox(height: 8),
                Text('Crisis Hotline: 1-800-273-8255'),
                SizedBox(height: 8),
                Text('Guidance Office: guidance@fcu.edu'),
                SizedBox(height: 8),
                Text('Phone: (555) 123-4567'),
              ],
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

  void _showTerms(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text('Terms & Conditions'),
            content: const SingleChildScrollView(
              child: Text(
                'By using this system, you agree to maintain confidentiality and use the platform responsibly. All reports are handled with discretion and in accordance with school policies.',
              ),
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
