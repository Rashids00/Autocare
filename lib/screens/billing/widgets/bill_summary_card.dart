import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BillSummaryCard extends StatelessWidget {
  final double subtotal;
  final double gstPercentage;

  const BillSummaryCard({
    super.key,
    required this.subtotal,
    this.gstPercentage = 18,
  });

  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.decimalPattern('en_IN');
    final double gstAmount = subtotal * gstPercentage / 100;
    final double totalAmount = subtotal + gstAmount;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 220, 252, 231),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color.fromARGB(255, 187, 247, 208),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow('Subtotal:', '₹${formatter.format(subtotal)}'),
          const SizedBox(height: 8),
          _buildRow(
            'GST (${gstPercentage.toInt()}%):',
            '₹${formatter.format(gstAmount)}',
          ),
          const SizedBox(height: 2),
          const Divider(thickness: 2, color: Color(0xFFBBF7D0)),
          _buildRow(
            'Total Amount:',
            '₹${formatter.format(totalAmount)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isTotal ? FontWeight.w700 : FontWeight.w400,
            fontSize: isTotal ? 18 : 14,
            color: isTotal ? const Color(0xFF047857) : const Color(0xFF064E3B),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: isTotal ? 20 : 14,
            color: isTotal ? const Color(0xFF047857) : const Color(0xFF064E3B),
          ),
        ),
      ],
    );
  }
}
