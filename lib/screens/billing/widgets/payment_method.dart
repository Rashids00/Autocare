import 'package:autocare_client/widgets/dropdown.dart';
import 'package:flutter/material.dart';

class PaymentMethodDropdown extends StatefulWidget {
  const PaymentMethodDropdown({super.key});

  @override
  State<PaymentMethodDropdown> createState() => _PaymentMethodDropdownState();
}

class _PaymentMethodDropdownState extends State<PaymentMethodDropdown> {
  String? selectedMethod = 'Cash';

  final List<String> paymentMethods = ['Cash', 'Card', 'UPI', 'Pending'];

  @override
  Widget build(BuildContext context) {
    return CustomDropdown(
      label: 'Payment Method',
      value: selectedMethod,
      items: paymentMethods,
      onChanged: (value) {
        setState(() {
          selectedMethod = value;
        });
      },
    );
  }
}
