import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Earnings', style: AppTextStyles.title),
              const SizedBox(height: 16),
              const _BalanceCard(),
              const SizedBox(height: 20),
              const Text(
                'Payout History',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 10),
              const _PayoutRow(
                date: 'Oct 24, 2023',
                label: '2 jobs • Completed',
                amount: '\$840.00',
              ),
              const _PayoutRow(
                date: 'Oct 17, 2023',
                label: '2 jobs • Completed',
                amount: '\$922.50',
              ),
              const _PayoutRow(
                date: 'Oct 10, 2023',
                label: '1 job • Completed',
                amount: '\$755.00',
              ),
              const _PayoutRow(
                date: 'Oct 3, 2023',
                label: '3 jobs • Completed',
                amount: '\$1,120.00',
              ),
              const SizedBox(height: 8),
              Text(
                'Processing times may vary based on your bank. Pending payouts are usually released within 2–3 business days.',
                style: AppTextStyles.label.copyWith(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BalanceCard extends StatelessWidget {
  const _BalanceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x11000000),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Available Balance',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: kTextSecondary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '\$4,250.00',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '\$120.50 Pending Payout',
            style: AppTextStyles.label.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 16),
          const _SegmentControl(),
          const SizedBox(height: 14),
          Text(
            'Weekly Payout Earnings',
            style: AppTextStyles.label.copyWith(fontSize: 12),
          ),
          const SizedBox(height: 4),
          const Text(
            '\$1,842.00',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: kPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentControl extends StatelessWidget {
  const _SegmentControl();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: const [
          _SegmentChip(label: 'Today', selected: false),
          _SegmentChip(label: 'Week', selected: true),
          _SegmentChip(label: 'Month', selected: false),
        ],
      ),
    );
  }
}

class _SegmentChip extends StatelessWidget {
  final String label;
  final bool selected;

  const _SegmentChip({required this.label, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 32,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? kTextPrimary : kTextSecondary,
          ),
        ),
      ),
    );
  }
}

class _PayoutRow extends StatelessWidget {
  final String date;
  final String label;
  final String amount;

  const _PayoutRow({
    required this.date,
    required this.label,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: kBorderColor)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                date,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: kTextPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(label, style: AppTextStyles.label.copyWith(fontSize: 12)),
            ],
          ),
          const Spacer(),
          Text(
            amount,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: kTextPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
