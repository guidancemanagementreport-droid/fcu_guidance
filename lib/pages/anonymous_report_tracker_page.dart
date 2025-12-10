import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/toast_utils.dart';
import '../widgets/sticky_navigation_bar.dart';

class AnonymousReportTrackerPage extends StatefulWidget {
  const AnonymousReportTrackerPage({super.key});

  @override
  State<AnonymousReportTrackerPage> createState() =>
      _AnonymousReportTrackerPageState();
}

class _AnonymousReportTrackerPageState
    extends State<AnonymousReportTrackerPage> {
  final _trackingIdController = TextEditingController();

  @override
  void dispose() {
    _trackingIdController.dispose();
    super.dispose();
  }

  void _trackReport() {
    if (_trackingIdController.text.isEmpty) {
      ToastUtils.showError('Please enter a tracking ID');
      return;
    }

    // In a real app, this would query the database
    ToastUtils.showInfo('Tracking report status...');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StickyNavigationBar(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Track Your Report',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your tracking ID to check the status of your anonymous report',
                style: TextStyle(fontSize: 14, color: AppTheme.mediumGray),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _trackingIdController,
                decoration: const InputDecoration(
                  labelText: 'Tracking ID',
                  hintText: 'Enter your tracking ID',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _trackReport,
                child: const Text('Track Report'),
              ),
              const SizedBox(height: 32),
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                'Report Status',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.deepBlue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Enter a tracking ID above to view your report status.',
                style: TextStyle(fontSize: 14, color: AppTheme.mediumGray),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
