import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/toast_utils.dart';
import '../widgets/sticky_navigation_bar.dart';

class AnonymousReportFormPage extends StatefulWidget {
  const AnonymousReportFormPage({super.key});

  @override
  State<AnonymousReportFormPage> createState() =>
      _AnonymousReportFormPageState();
}

class _AnonymousReportFormPageState extends State<AnonymousReportFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _detailsController = TextEditingController();
  final _trackingIdController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _detailsController.dispose();
    _trackingIdController.dispose();
    super.dispose();
  }

  void _submitReport() {
    if (_formKey.currentState!.validate()) {
      // Generate tracking ID
      final trackingId = DateTime.now().millisecondsSinceEpoch
          .toString()
          .substring(7);
      _trackingIdController.text = trackingId;

      ToastUtils.showSuccess(
        'Report submitted successfully. Tracking ID: $trackingId',
      );

      // Clear form
      _titleController.clear();
      _detailsController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StickyNavigationBar(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Submit an Anonymous Report',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.deepBlue,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Your identity will remain confidential',
                  style: TextStyle(fontSize: 14, color: AppTheme.mediumGray),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _titleController,
                  decoration: const InputDecoration(
                    labelText: 'Report Title',
                    hintText: 'Enter a brief title for your report',
                  ),
                  validator:
                      (value) =>
                          value?.isEmpty ?? true
                              ? 'Please enter a title'
                              : null,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _detailsController,
                  decoration: const InputDecoration(
                    labelText: 'Report Details',
                    hintText: 'Provide detailed information about the incident',
                  ),
                  maxLines: 8,
                  validator:
                      (value) =>
                          value?.isEmpty ?? true
                              ? 'Please enter details'
                              : null,
                ),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _trackingIdController,
                  decoration: const InputDecoration(
                    labelText: 'Tracking ID',
                    hintText: 'Will be generated after submission',
                  ),
                  enabled: false,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _submitReport,
                  child: const Text('Submit Report'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
