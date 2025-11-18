import 'package:autocare_client/widgets/dropdown.dart';
import 'package:autocare_client/widgets/section_title.dart';
import 'package:flutter/material.dart';

class ProgressUpdateCard extends StatefulWidget {
  const ProgressUpdateCard({super.key});

  @override
  State<ProgressUpdateCard> createState() => _ProgressUpdateCardState();
}

class _ProgressUpdateCardState extends State<ProgressUpdateCard> {
  String? selectedWorkItem = 'Brake Pad Replacement';
  String? selectedProgressStatus = 'Completed';

  final List<String> workItems = [
    'Brake Pad Replacement',
    'Oil Change',
    'Air Filter Cleaning',
  ];

  final List<String> progressStatuses = [
    'Started',
    '50% Complete',
    '75% Complete',
    'Completed',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                SectionTitle(title: 'Add Progress Update'),
              ],
            ),
            const SizedBox(height: 24),

            // Work Item Dropdown
            CustomDropdown(
              label: "Work Item",
              value: selectedWorkItem,
              items: workItems,
              onChanged: (val) {
                setState(() => selectedWorkItem = val);
              },
            ),
            const SizedBox(height: 20),

            // Progress Status Dropdown
            CustomDropdown(
              label: "Progress Status",
              value: selectedProgressStatus,
              items: progressStatuses,
              onChanged: (val) {
                setState(() => selectedProgressStatus = val);
              },
            ),
            const SizedBox(height: 20),

            // Notes Text Field
            const Text(
              "Notes",
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const TextField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: "Add any notes or issues...",
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                ),
              ),
            ),
          ],
        ),
      );
  }
}
