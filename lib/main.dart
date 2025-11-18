import 'package:autocare_client/screens/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'theme/app_theme.dart';

void main() { 
  runApp(const AutoCareApp());
}

class AutoCareApp extends StatelessWidget {
  const AutoCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AutoCare Pro',
      theme: getAppTheme(), 
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}