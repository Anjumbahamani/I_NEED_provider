import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class ManageServicesScreen extends StatefulWidget {
  const ManageServicesScreen({super.key});

  @override
  State<ManageServicesScreen> createState() => _ManageServicesScreenState();
}

class _ManageServicesScreenState extends State<ManageServicesScreen> {
  final Map<String, bool> _services = {
    'Plumbing': true,
    'Electrical': true,
    'Cleaning': true,
    'Painting': false,
    'Carpentry': true,
    'Pest Control': false,
  };

  IconData _iconForService(String name) {
    switch (name) {
      case 'Plumbing':
        return Icons.plumbing_outlined;
      case 'Electrical':
        return Icons.bolt_outlined;
      case 'Cleaning':
        return Icons.cleaning_services_outlined;
      case 'Painting':
        return Icons.format_paint_outlined;
      case 'Carpentry':
        return Icons.handyman_outlined;
      case 'Pest Control':
        return Icons.bug_report_outlined;
      default:
        return Icons.build_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _ManageServicesAppBar(),
            const Divider(height: 1, color: Color(0xFFE5E5E5)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E5E5)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Services Offered',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: kTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Select the services you can provide',
                        style: TextStyle(fontSize: 12, color: kTextSecondary),
                      ),
                      const SizedBox(height: 12),
                      ..._services.entries.map((e) {
                        final isLast = e.key == _services.keys.last;
                        return Column(
                          children: [
                            _serviceRow(e.key, e.value),
                            if (!isLast)
                              const Divider(
                                height: 14,
                                color: Color(0xFFE5E5E5),
                              ),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),

              child: PrimaryButton(label: 'Save Changes', onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceRow(String label, bool value) {
    final icon = _iconForService(label);
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: kTextPrimary, size: 18),
        ),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(fontSize: 14, color: kTextPrimary)),
        const Spacer(),
        Switch(
          value: value,
          activeColor: Colors.white,
          activeTrackColor: kPrimaryColor,
          inactiveTrackColor: const Color(0xFFE5E5E5),
          inactiveThumbColor: Colors.white,
          onChanged: (v) => setState(() => _services[label] = v),
        ),
      ],
    );
  }
}

class _ManageServicesAppBar extends StatelessWidget {
  const _ManageServicesAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12).copyWith(top: 4),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(width: 4),
            const Text(
              'Manage Services',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
