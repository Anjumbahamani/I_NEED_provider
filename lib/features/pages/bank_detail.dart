import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class BankDetailsScreen extends StatefulWidget {
  const BankDetailsScreen({super.key});

  @override
  State<BankDetailsScreen> createState() => _BankDetailsScreenState();
}

class _BankDetailsScreenState extends State<BankDetailsScreen> {
  int _accountType = 1; // 0: Regional, 1: Direct
  int _upiType = 0; // 0: GPay, 1: PhonePe

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _BankDetailsAppBar(),
            const Divider(height: 1, color: Color(0xFFE5E5E5)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Account Type',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _accountTypeCard(
                      index: 0,
                      title: 'Regional Admin Payout',
                      subtitle: 'Payouts managed by your regional admin.',
                    ),
                    const SizedBox(height: 8),
                    _accountTypeCard(
                      index: 1,
                      title: 'Direct Service Provider Payout',
                      subtitle:
                          'Receive payments directly to your bank account.',
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'Payout Account',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Enter your banking information to receive payments for completed services.',
                      style: TextStyle(fontSize: 12, color: kTextSecondary),
                    ),
                    const SizedBox(height: 14),
                    _labeledField(
                      label: 'Account Holder Name',
                      hint: 'Enter name as per bank',
                    ),
                    const SizedBox(height: 12),
                    _labeledField(
                      label: 'Account Number',
                      hint: 'Enter 12-16 digit account number',
                    ),
                    const SizedBox(height: 12),
                    _labeledField(label: 'IFSC Code', hint: 'e.g. SBIN0001234'),
                    const SizedBox(height: 12),
                    _labeledField(
                      label: 'Bank Name',
                      hint: 'Enter your bank name',
                    ),
                    const SizedBox(height: 16),
                    const Center(
                      child: Text(
                        'or pay with UPI',
                        style: TextStyle(fontSize: 11, color: kTextSecondary),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'UPI',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: kTextPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _upiOption(
                      index: 0,
                      assetName:
                          null, // replace with Image.asset if you add logos
                      title: 'Google Pay',
                    ),
                    const SizedBox(height: 8),
                    _upiOption(index: 1, assetName: null, title: 'PhonePe'),
                    const SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: const BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x11000000),
                    blurRadius: 8,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: PrimaryButton(label: 'Save Details', onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountTypeCard({
    required int index,
    required String title,
    required String subtitle,
  }) {
    final selected = _accountType == index;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => setState(() => _accountType = index),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? kPrimaryColor : const Color(0xFFE5E5E5),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            _radioDot(selected),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _upiOption({
    required int index,
    String? assetName,
    required String title,
  }) {
    final selected = _upiType == index;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => setState(() => _upiType = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? kPrimaryColor : const Color(0xFFE5E5E5),
            width: selected ? 1.4 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFE5F0FF),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                title[0],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: kPrimaryColor,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 14, color: kTextPrimary),
            ),
            const Spacer(),
            _radioDot(selected),
          ],
        ),
      ),
    );
  }

  Widget _radioDot(bool selected) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? kPrimaryColor : const Color(0xFFD1D5DB),
          width: 2,
        ),
      ),
      child: selected
          ? Center(
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: kPrimaryColor,
                ),
              ),
            )
          : null,
    );
  }

  Widget _labeledField({required String label, required String hint}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: kTextSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 13, color: kTextSecondary),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE5E5E5)),
            ),
          ),
        ),
      ],
    );
  }
}

class _BankDetailsAppBar extends StatelessWidget {
  const _BankDetailsAppBar();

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
              'Bank Details',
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
