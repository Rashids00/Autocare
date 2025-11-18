import 'package:autocare_client/widgets/back_button.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';

class JobCardHeader extends StatelessWidget {
  final String jobId;
  final String vehicleNumber;
  final String vehicleName;

  const JobCardHeader({
    super.key,
    required this.jobId,
    required this.vehicleNumber,
    required this.vehicleName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 30),
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppColors.lightGradient),
      child: Stack(
        children: [
          // Center content
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Job Card',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.16,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '#$jobId',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.16,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$vehicleNumber • $vehicleName',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withOpacity(0.9),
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
