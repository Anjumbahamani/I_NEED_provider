import 'package:flutter/material.dart';
import 'package:ineed_provider/features/pages/availability_setting_screen.dart';
import 'package:ineed_provider/features/pages/bank_detail.dart';
import 'package:ineed_provider/features/pages/help_support_screen.dart';
import 'package:ineed_provider/features/pages/manage_service.dart';
import 'package:ineed_provider/features/pages/ratings_reviews_screen.dart';
import 'package:ineed_provider/theme/app_theme.dart';
import 'package:ineed_provider/widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('Profile', style: AppTextStyles.title),
              ),
              const SizedBox(height: 16),
              const _HeaderCard(),
              const SizedBox(height: 20),
              _sectionTitle('Account'),
              _ProfileTile(
                title: 'Personal Details',
                icon: Icons.person_outline,
                onTap: () {
                  // TODO: replace with your real screen
                  // Navigator.push(context,
                  //   MaterialPageRoute(builder: (_) => const PersonalDetailsScreen()),
                  // );
                },
              ),
              _ProfileTile(
                title: 'Services Offered',
                icon: Icons.build_circle_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManageServicesScreen(),
                    ),
                  );
                },
              ),
              _ProfileTile(
                title: 'Availability & Hours',
                icon: Icons.access_time,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AvailabilitySettingsScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _ProfileTile(
                title: 'Help & Support',
                icon: Icons.help_outline,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HelpSupportScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              _sectionTitle('Financial'),
              _ProfileTile(
                title: 'Bank Details',
                icon: Icons.account_balance_outlined,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const BankDetailsScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),

              _sectionTitle('Feedback'),
              _ProfileTile(
                title: 'Ratings & Reviews',
                icon: Icons.star_border_rounded,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RatingsReviewsScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Logout',
                onPressed: () {
                  // add your logout logic here
                },
                color: const Color(0xFFEF4444),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text(
          title,
          style: AppTextStyles.label.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: kTextSecondary,
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E3A8A), Color(0xFF0EA5E9)],
        ),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 32,
            backgroundColor: Colors.white24,
            child: CircleAvatar(
              radius: 26,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, color: kPrimaryColor, size: 30),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Johnathan Doe',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  '+1 123‑4567',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'VERIFIED PROVIDER',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFBBF7D0),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  const _ProfileTile({required this.title, required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorderColor),
      ),
      child: ListTile(
        leading: Icon(icon, color: kPrimaryColor),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: kTextPrimary,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: kTextSecondary,
        ),
        onTap: onTap,
      ),
    );
  }
}
