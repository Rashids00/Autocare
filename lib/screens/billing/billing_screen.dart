import 'package:autocare_client/screens/billing/widgets/bill_summary_card.dart';
import 'package:autocare_client/screens/billing/widgets/billing_buttons.dart';
import 'package:autocare_client/screens/billing/widgets/customer_details_card/customer_details_card.dart';
import 'package:autocare_client/screens/billing/widgets/header.dart';
import 'package:autocare_client/screens/billing/widgets/labour_charge_card.dart';
import 'package:autocare_client/screens/billing/widgets/payment_method.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';

class BillingScreen extends StatelessWidget {
  const BillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BillingHeader(jobCardId: 'JC001234'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(
                  top: 25,
                  bottom: 4,
                  left: 25,
                  right: 25,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomerDetailsCard(),
                    const SizedBox(height: 15),

                    const SectionTitle(title: 'Labor Charges'),
                    const SizedBox(height: 15),

                    const LabourChargeCard(
                      title: 'Oil Change Service',
                      subtitle: 'Labor only',
                      initialPrice: 600,
                    ),
                    const LabourChargeCard(
                      title: 'Brake Pad Replacement',
                      subtitle: 'Front + Rear',
                      initialPrice: 1500,
                    ),
                    const LabourChargeCard(
                      title: 'Air Filter Cleaning',
                      subtitle: 'Engine + Cabin',
                      initialPrice: 350,
                    ),

                    const SizedBox(height: 10),
                    const BillSummaryCard(
                      subtotal: 7800,
                    ),

                    const SizedBox(height: 15),
                    const PaymentMethodDropdown(),

                    const SizedBox(height: 15),
                    const BillingButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
