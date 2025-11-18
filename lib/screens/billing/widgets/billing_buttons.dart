import 'package:autocare_client/widgets/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart';


class BillingButtons extends StatelessWidget {
  
  const BillingButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
      child: Row(
        children: [
          
          Expanded(
            child: GradientActionButton(
              label: 'Generate Invoice',
              icon: Icons.description,
              onPressed: (){},
              gradient: AppColors.successGradient,
            ),
          ),
          const SizedBox(width: 16),
          
          Expanded(
            child: GradientActionButton(
              label: 'Print Bill',
              icon: Icons.print,
              onPressed: (){},
              gradient: AppColors.lightGradient,
            ),
          ),
        ],
      ),
    );
  }
}
