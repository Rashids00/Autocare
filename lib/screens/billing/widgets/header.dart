import 'package:flutter/material.dart';
import 'package:autocare_client/widgets/back_button.dart';
import 'package:autocare_client/theme/app_theme.dart';

class BillingHeader extends StatelessWidget {
  final String jobCardId;

  const BillingHeader({super.key, required this.jobCardId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 40),
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.lightGradient),
      child: Stack(
        children: [
          // Title and subtitle
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Create Bill',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Job Card #$jobCardId',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withOpacity(0.95),
                  ),
                ),
              ],
            ),
          ),
          Positioned(top: 6, left: 0, child: backButton(context)),
        ],
      ),
    );
  }
}
