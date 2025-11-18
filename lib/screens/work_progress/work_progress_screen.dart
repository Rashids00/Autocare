import 'package:autocare_client/screens/work_progress/widgets/header.dart';
import 'package:autocare_client/screens/work_progress/widgets/overall_progress.dart';
import 'package:autocare_client/screens/work_progress/widgets/progress_update_card.dart';
import 'package:autocare_client/screens/work_progress/widgets/work_checklist_card.dart';
import 'package:autocare_client/screens/work_progress/widgets/work_progress_buttons.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';

class WorkProgressScreen extends StatelessWidget {
  const WorkProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WorkProgressHeader(jobCardId: 'JC001234'),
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
                    const OverallProgressCard(percentage: 70),
                    const SizedBox(height: 15),
                    const SectionTitle(title: 'Work Items Checklist'),
                    const SizedBox(height: 15),

                    const WorkChecklistCard(
                      title: 'Oil Change',
                      description: 'Completed at 2:30 PM',
                      status: WorkStatus.done,
                    ),

                    const WorkChecklistCard(
                      title: 'Brake Pad Replacement',
                      description: 'In Progress - 60% complete',
                      status: WorkStatus.percentage,
                      percent: 50,
                    ),

                    const WorkChecklistCard(
                      title: 'Air Filter Cleaning',
                      description: 'Pending',
                      status: WorkStatus.queue,
                    ),
                    const SizedBox(height: 15),

                    const ProgressUpdateCard(),

                    const SizedBox(height: 15),
                    const WorkProgressButtons()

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
