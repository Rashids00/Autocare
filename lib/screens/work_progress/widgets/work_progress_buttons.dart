import 'package:autocare_client/widgets/gradient_button.dart';
import 'package:autocare_client/widgets/outlined_button.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';


class WorkProgressButtons extends StatelessWidget {
  const WorkProgressButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Row(
        children: [
          // Gradient Button
          Expanded(
            child: GradientActionButton(
              label: 'Save Update',
              icon: Icons.save,
              onPressed: () {
                // Handle save update
              },
              gradient: AppColors.lightGradient,
            ),
          ),
          const SizedBox(width: 16),
          // Outlined Button
          Expanded(
            child: OutlinedActionButton(
              label: 'Notify Customer',
              icon: Icons.notification_add,
              onPressed: () {
                // Handle notify customer
              },
              textColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
