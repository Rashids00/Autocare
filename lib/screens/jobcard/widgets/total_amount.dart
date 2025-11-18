import 'package:flutter/material.dart';
import 'package:autocare_client/theme/app_theme.dart'; 

class TotalAmountRow extends StatelessWidget {
  final String amount;

  const TotalAmountRow({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, left: 4, right: 4, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            'Total Amount',
            style: TextStyle(
              fontFamily: AppFonts.primaryFont,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.dark,
            ),
          ),
          Text(
            amount,
            style: const TextStyle(
              fontFamily: AppFonts.primaryFont,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}
