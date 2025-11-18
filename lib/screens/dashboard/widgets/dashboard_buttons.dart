import 'package:autocare_client/widgets/gradient_button.dart';
import 'package:autocare_client/widgets/outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';


class DashboardButtons extends StatelessWidget {
  const DashboardButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Row(
        children: [
          // Gradient Button
          Expanded(
            child: GradientActionButton(
              label: 'New Entry',
              icon: Icons.add,
              onPressed: () {
                // Handle new entry
              },
              gradient: AppColors.lightGradient,
            ),
          ),
          const SizedBox(width: 16),
          // Outlined Button
          Expanded(
            child: OutlinedActionButton(
              label: 'Reports',
              icon: Icons.insert_chart_outlined_outlined,
              onPressed: () {
                // Handle reports
              },
              textColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
