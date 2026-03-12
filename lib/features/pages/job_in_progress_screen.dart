import 'package:flutter/material.dart';
import 'package:ineed_provider/features/pages/job_completed.dart';
import 'package:ineed_provider/theme/app_theme.dart';

class JobInProgressScreen extends StatelessWidget {
  const JobInProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            const _JobInProgressAppBar(),
            const Divider(height: 1, color: Color(0xFFE5E5E5)),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _JobTitle(),
                    SizedBox(height: 20),
                    _CustomerDetailsSection(),
                    SizedBox(height: 24),
                    _JobStatusSection(),
                    SizedBox(height: 90),
                  ],
                ),
              ),
            ),
            const _BottomCompleteButton(),
          ],
        ),
      ),
    );
  }
}

// ------------------- APP BAR ------------------------

class _JobInProgressAppBar extends StatelessWidget {
  const _JobInProgressAppBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0).copyWith(top: 4),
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
              'Job Progress',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: kTextPrimary,
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert, color: kTextPrimary),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------- HEADER TITLE -------------------

class _JobTitle extends StatelessWidget {
  const _JobTitle();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'AC Deep Cleaning',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFE5F0FF),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'Live Session',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: kPrimaryColor,
            ),
          ),
        ),
      ],
    );
  }
}

// ------------------- CUSTOMER DETAILS ---------------

class _CustomerDetailsSection extends StatelessWidget {
  const _CustomerDetailsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer Details',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E5E5)),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color: kTextSecondary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'John Doe',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: kTextPrimary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '+1 (555) 000-1111',
                            style: TextStyle(
                              fontSize: 12,
                              color: kTextSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    _RoundIcon(Icons.call, kPrimaryColor),
                    SizedBox(width: 8),
                    _RoundIcon(Icons.chat_bubble_outline, kPrimaryColor),
                  ],
                ),
              ),
              const Divider(height: 1, color: Color(0xFFE5E5E5)),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Icon(
                      Icons.location_on_outlined,
                      size: 20,
                      color: kTextSecondary,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Address',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: kTextSecondary,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '123 Service Lane, Tech City, TC 56789',
                            style: TextStyle(fontSize: 13, color: kTextPrimary),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 8),
                    _RoundIcon(Icons.navigation_rounded, kPrimaryColor),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RoundIcon extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _RoundIcon(this.icon, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: const BoxDecoration(
        color: Color(0xFFE5F0FF),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: color),
    );
  }
}

// ------------------- JOB STATUS ---------------------

class _JobStatusSection extends StatelessWidget {
  const _JobStatusSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Job Status',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: kTextPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E5E5)),
          ),
          child: Column(
            children: const [
              _StatusStep(
                label: 'Booking Confirmed',
                subtitle: '09:00 AM',
                completed: true,
                isCurrent: false,
              ),
              _StatusStep(
                label: 'On the Way',
                subtitle: '09:45 AM',
                completed: true,
                isCurrent: false,
              ),
              _StatusStep(
                label: 'Arrived',
                subtitle: '10:05 AM',
                completed: true,
                isCurrent: false,
              ),
              _StatusStep(
                label: 'Job Started',
                subtitle: 'Active now',
                completed: true,
                isCurrent: true,
              ),
              _StatusStep(
                label: 'Completed',
                subtitle: '',
                completed: false,
                isCurrent: false,
                isLast: true,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusStep extends StatelessWidget {
  final String label;
  final String subtitle;
  final bool completed;
  final bool isCurrent;
  final bool isLast;

  const _StatusStep({
    required this.label,
    required this.subtitle,
    this.completed = false,
    this.isCurrent = false,
    this.isLast = false,
  });

  Color get _activeColor =>
      completed || isCurrent ? kPrimaryColor : const Color(0xFFD1D5DB);

  @override
  Widget build(BuildContext context) {
    final textColor = isCurrent ? kPrimaryColor : kTextPrimary;
    final subColor = isCurrent
        ? kPrimaryColor
        : kTextSecondary.withOpacity(0.9);

    return Padding(
      padding: EdgeInsets.only(left: 16, right: 16, bottom: isLast ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: completed || isCurrent ? kPrimaryColor : Colors.white,
                  border: Border.all(color: _activeColor, width: 2),
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 28,
                  color: completed || isCurrent
                      ? _activeColor
                      : const Color(0xFFE5E5E5),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                    color: textColor,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 11, color: subColor),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------- BOTTOM BUTTON ------------------

class _BottomCompleteButton extends StatelessWidget {
  const _BottomCompleteButton();

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const JobCompletedScreen()),
            );
          },
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Mark as Completed',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
              SizedBox(width: 8),
              Icon(Icons.check_rounded, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
