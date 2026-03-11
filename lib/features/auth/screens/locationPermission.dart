import 'package:flutter/material.dart';
import 'package:ineed_provider/features/auth/screens/provider_status.dart';

import 'package:ineed_provider/theme/app_theme.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// 🔵 Logo
            Image.asset("assets/images/logo.png", height: 60),

            const SizedBox(height: 40),

            /// 🔵 Illustration
            Image.asset("assets/images/location.png", height: 200),

            const SizedBox(height: 30),

            /// 🔵 Title
            const Text(
              "Enable location to find\nservices near you",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 12),

            /// 🔵 Description
            const Text(
              "This helps us connect you with the best rated professionals in your immediate area for faster response times",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.textLight),
            ),

            const Spacer(),

            /// 🔵 Allow Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: 0,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProviderStatusScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Allow location",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              "Skip for now",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
