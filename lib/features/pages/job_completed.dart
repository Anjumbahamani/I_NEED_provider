import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';

class JobCompletedScreen extends StatelessWidget {
  const JobCompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _JobCompletedAppBar(),
            const Divider(height: 1, color: Color(0xFFE5E5E5)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 20,
                ),
                child: Column(
                  children: const [
                    _CompletionCard(),
                    SizedBox(height: 16),
                    _BottomNoteText(),
                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JobCompletedAppBar extends StatelessWidget {
  const _JobCompletedAppBar();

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
              'Job Completed',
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

class _CompletionCard extends StatelessWidget {
  const _CompletionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xFFBBF7D0),
            ),
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF22C55E),
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 40,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Great job, Alex!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Here is a summary of the service you\njust completed.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: kTextSecondary),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E5E5)),
            ),
            child: Column(
              children: const [
                _SummaryRow(
                  icon: Icons.bolt_rounded,
                  title: 'Electrical Repair',
                  subtitle: 'Service',
                ),
                SizedBox(height: 10),
                _SummaryRow(
                  icon: Icons.person_outline,
                  title: 'Sarah Jenkins',
                  subtitle: 'Customer',
                ),
                SizedBox(height: 10),
                _SummaryRow(
                  icon: Icons.access_time,
                  title: '2:45 PM',
                  subtitle: 'Completion Time',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFE0F2FE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: const [
                Icon(
                  Icons.account_balance_wallet_rounded,
                  size: 22,
                  color: kPrimaryColor,
                ),
                SizedBox(width: 10),
                Text(
                  'Total Payout',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: kTextPrimary,
                  ),
                ),
                Spacer(),
                Text(
                  '\$55.00',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: kPrimaryColor,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.chevron_right_rounded, color: kTextSecondary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SummaryRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFE5F0FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: kPrimaryColor),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 12, color: kTextSecondary),
            ),
          ],
        ),
      ],
    );
  }
}

class _BottomNoteText extends StatelessWidget {
  const _BottomNoteText();

  @override
  Widget build(BuildContext context) {
    return Text(
      '• Earnings will be available in your balance within 24 hours. '
      'A digital receipt has been sent to the customer.',
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 12, color: kTextSecondary),
    );
  }
}
