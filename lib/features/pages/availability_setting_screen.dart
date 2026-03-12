import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class AvailabilitySettingsScreen extends StatefulWidget {
  const AvailabilitySettingsScreen({super.key});

  @override
  State<AvailabilitySettingsScreen> createState() =>
      _AvailabilitySettingsScreenState();
}

class _AvailabilitySettingsScreenState
    extends State<AvailabilitySettingsScreen> {
  final Map<String, bool> _enabled = {
    'Monday': true,
    'Tuesday': true,
    'Wednesday': true,
    'Thursday': true,
    'Friday': true,
    'Saturday': false,
    'Sunday': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _AvailabilityAppBar(),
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
                        'Weekly Schedule',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: kTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Set your working days and hours',
                        style: TextStyle(fontSize: 12, color: kTextSecondary),
                      ),
                      const SizedBox(height: 12),
                      ..._enabled.entries.map((e) {
                        final isLast = e.key == _enabled.keys.last;
                        return Column(
                          children: [
                            _dayRow(e.key, e.value),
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
            Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                // padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 12),
                // decoration: const BoxDecoration(
                //   color: Colors.white,
                //   boxShadow: [
                //     BoxShadow(
                //       color: Color(0x11000000),
                //       blurRadius: 8,
                //       offset: Offset(0, -2),
                //     ),
                //   ],
                // ),
                child: PrimaryButton(label: 'Save Changes', onPressed: () {}),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dayRow(String day, bool enabled) {
    final isWeekend = day == 'Saturday' || day == 'Sunday';
    final timeText = enabled && !isWeekend
        ? '09:00 AM - 06:00 PM'
        : 'Unavailable';

    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              timeText,
              style: TextStyle(
                fontSize: 12,
                color: enabled && !isWeekend ? kPrimaryColor : kTextSecondary,
              ),
            ),
          ],
        ),
        const Spacer(),
        Switch(
          value: enabled,
          activeColor: Colors.white,
          activeTrackColor: kPrimaryColor,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: const Color(0xFFE5E5E5),
          onChanged: (v) => setState(() => _enabled[day] = v),
        ),
      ],
    );
  }
}

class _AvailabilityAppBar extends StatelessWidget {
  const _AvailabilityAppBar();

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
              'Availability Settings',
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
