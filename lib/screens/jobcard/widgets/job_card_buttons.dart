import 'package:autocare_client/widgets/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';


class JobCardButtons extends StatelessWidget {
  final VoidCallback? onUpdatePressed;
  final VoidCallback? onCreatePressed;

  const JobCardButtons({super.key, this.onUpdatePressed, this.onCreatePressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Row(
        children: [
          
          Expanded(
            child: GradientActionButton(
              label: 'Update',
              icon: Icons.update,
              onPressed: onUpdatePressed,
              gradient: AppColors.lightGradient,
            ),
          ),
          const SizedBox(width: 16),
          
          Expanded(
            child: GradientActionButton(
              label: 'Create',
              icon: Icons.create,
              onPressed: onCreatePressed,
              gradient: AppColors.successGradient,
            ),
          ),
        ],
      ),
    );
  }
}
