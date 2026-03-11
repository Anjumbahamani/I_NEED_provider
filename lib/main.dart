import 'package:flutter/material.dart';
import 'package:ineed_provider/components/navigation_bar.dart';
import 'package:ineed_provider/features/auth/screens/onboarding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF1F1F1),
        brightness: Brightness.light,
      ),
      // home: const SplashScreen(),
      home: const MainNavigation(),
    );
  }
}
