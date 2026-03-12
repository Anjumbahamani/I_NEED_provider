import 'package:flutter/material.dart';
import 'package:ineed_provider/features/pages/job_in_progress_screen.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class JobRequestScreen extends StatelessWidget {
  const JobRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20,
                      color: kTextPrimary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Job Request',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: kTextPrimary,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F2FE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'NEW REQUEST · EXPIRES IN 2H',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0369A1),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const _InfoBlock(
                      title: 'Service Type',
                      children: [
                        _InfoRow('Deep Kitchen Cleaning'),
                        SizedBox(height: 8),
                        _CustomerRow(),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const _InfoBlock(
                      title: 'Schedule',
                      children: [
                        _InfoRow('Thursday, Nov 16'),
                        SizedBox(height: 6),
                        _InfoRow(
                          '09:00 AM – 01:00 PM (4 hours)',
                          icon: Icons.access_time,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const _LocationBlock(),
                    const SizedBox(height: 12),
                    const _InfoBlock(
                      title: 'Notes from customer',
                      children: [
                        Text(
                          'Hi I need a thorough deep cleaning of my kitchen including the oven and inside the refrigerator. We have a small dog but he will be in the backyard during the service. Please bring your own heavy‑duty cleaning supplies if possible.',
                          style: TextStyle(fontSize: 13, color: kTextPrimary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const _EstimateBlock(),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: kCardColor,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 10,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      label: 'Reject',
                      isOutlined: true,
                      color: const Color(0xFFEF4444),
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: PrimaryButton(
                      label: 'Accept',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const JobInProgressScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InfoBlock({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String text;
  final IconData? icon;

  const _InfoRow(this.text, {this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon != null) Icon(icon, size: 18, color: kTextSecondary),
        if (icon != null) const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: kTextPrimary,
            ),
          ),
        ),
      ],
    );
  }
}

class _CustomerRow extends StatelessWidget {
  const _CustomerRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        CircleAvatar(
          radius: 16,
          backgroundColor: Color(0xFFE5F0FF),
          child: Icon(Icons.person, size: 18, color: kPrimaryColor),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sarah Williams',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: kTextPrimary,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Verified member since 2021',
                style: TextStyle(fontSize: 11, color: kTextSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _LocationBlock extends StatelessWidget {
  const _LocationBlock();

  @override
  Widget build(BuildContext context) {
    return _InfoBlock(
      title: 'Location',
      children: [
        const _InfoRow(
          '124B North Highland Ave',
          icon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 2),
        const Text(
          'Los Angeles, CA 90036',
          style: TextStyle(fontSize: 12, color: kTextSecondary),
        ),
        const SizedBox(height: 10),
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xFFDDE7FB),
          ),
          alignment: Alignment.center,
          child: const Text(
            'Map of Los Angeles showing location',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: kTextSecondary),
          ),
        ),
      ],
    );
  }
}

class _EstimateBlock extends StatelessWidget {
  const _EstimateBlock();

  @override
  Widget build(BuildContext context) {
    return _InfoBlock(
      title: 'Estimate',
      children: const [
        _EstimateRow(
          label: 'Estimated Earnings',
          value: '\$185.00',
          bold: true,
        ),
        SizedBox(height: 4),
        _EstimateRow(
          label: 'Platform Fee',
          value: '\$‑18.50',
          color: kTextSecondary,
        ),
      ],
    );
  }
}

class _EstimateRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final Color? color;

  const _EstimateRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
            color: color ?? kTextSecondary,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
            color: color ?? kTextPrimary,
          ),
        ),
      ],
    );
  }
}
