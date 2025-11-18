import 'package:autocare_client/screens/billing/billing_screen.dart';
import 'package:autocare_client/screens/jobcard/widgets/additional_work_card.dart';
import 'package:autocare_client/screens/jobcard/widgets/header.dart';
import 'package:autocare_client/screens/jobcard/widgets/job_card_buttons.dart';
import 'package:autocare_client/screens/jobcard/widgets/total_amount.dart';
import 'package:autocare_client/screens/jobcard/widgets/work_item_card.dart';
import 'package:autocare_client/screens/jobcard/widgets/worker_card.dart';
import 'package:autocare_client/screens/work_progress/work_progress_screen.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';
import 'package:autocare_client/models/vehicle_card_model.dart';

class JobCardScreen extends StatelessWidget {
  final VehicleModel vehicle;

  const JobCardScreen({super.key, required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            JobCardHeader(
              jobId: 'JC001234',
              vehicleNumber: vehicle.vehicleNumber,
              vehicleName: vehicle.vehicleName,
            ),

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
                    const WorkerCard(
                      name: 'Ravi Kumar',
                      role: 'Senior Mechanic',
                      status: 'In Progress',
                    ),
                    const SizedBox(height: 15),

                    const SectionTitle(title: 'Work Items'),
                    const SizedBox(height: 15),

                    WorkItemCard(
                      title: 'Oil Change',
                      status: WorkStatus.done,
                      description: 'Change engine oil and filter',
                      price: "₹2700",
                    ),

                    WorkItemCard(
                      title: "Brake Pad Replacement",
                      description: "Front + Rear Pads",
                      price: "₹4,200",
                      status: WorkStatus.inProgress,
                    ),

                    WorkItemCard(
                      title: "Air Filter Cleaning",
                      description: "Engine + Cabin Filter",
                      price: "₹800",
                      status: WorkStatus.pending,
                    ),

                    const AdditionalWorkCard(),
                    const TotalAmountRow(amount: "₹7,500"),
                    JobCardButtons(
                      onUpdatePressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WorkProgressScreen(),
                          ),
                        );
                      },
                      onCreatePressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BillingScreen(),
                          ),
                        );
                      },
                    ),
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
