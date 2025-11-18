import 'package:autocare_client/db/vehicles.dart';
import 'package:autocare_client/models/dashboard_stats_model.dart';
import 'package:autocare_client/screens/dashboard/widgets/dashboard_buttons.dart';
import 'package:autocare_client/screens/dashboard/widgets/header.dart';
import 'package:autocare_client/screens/dashboard/widgets/stats_card.dart';
import 'package:autocare_client/screens/dashboard/widgets/vehicle_card.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = DashboardStatsModel(activeJobs: 12, todaysRevenue: '18.5K');

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          children: [
            const DashboardHeader(
              businessName: 'Ravi Motors',
              date: "Today's Overview • June 25",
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
                    DashboardStatsCard(stats: stats),
                    const SizedBox(height: 24),
                    const SectionTitle(title: 'Recent Vehicles'),

                    const SizedBox(height: 16),
                    ...VehiclesDB.vehicles
                        .map((vehicle) => VehicleCard(vehicle: vehicle)),

                    const DashboardButtons(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
