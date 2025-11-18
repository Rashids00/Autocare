import 'package:autocare_client/screens/billing/widgets/customer_details_card/_info_row.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';

class CustomerDetailsCard extends StatelessWidget {
  const CustomerDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title:'Customer Details'),
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F8F8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                InfoRow(label: 'Name', value: 'Rahul Sharma'),
                SizedBox(height: 8),
                InfoRow(label: 'Vehicle', value: 'KA 01 AB 1234 • Honda City'),
                SizedBox(height: 8),
                InfoRow(label: 'Phone', value: '+91 9876543210'),
              ],
            ),
          ),
        ],
        
      ),
    );
  }
}

