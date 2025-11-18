import 'package:autocare_client/theme/app_theme.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  final String businessName;
  final String date;

  const DashboardHeader({
    super.key,
    required this.businessName,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      width: double.infinity,
      decoration: const BoxDecoration(color: AppColors.primaryLight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            businessName,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            date,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color.fromRGBO(
                255,
                255,
                255,
                0.9,
              ), // or AppColors.white.withOpacity(0.9)
            ),
          ),
        ],
      ),
    );
  }
}
