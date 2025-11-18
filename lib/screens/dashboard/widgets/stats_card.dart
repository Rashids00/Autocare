import 'package:flutter/material.dart';
import 'package:autocare_client/models/dashboard_stats_model.dart';
import 'package:autocare_client/theme/app_theme.dart';

class DashboardStatsCard extends StatelessWidget {
  final DashboardStatsModel stats;

  const DashboardStatsCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _HoverCard(value: stats.activeJobs.toString(), label: 'Active Jobs'),
        const SizedBox(height: 12),
        _HoverCard(value: '₹${stats.todaysRevenue}', label: "Today's Revenue"),
      ],
    );
  }
}

class _HoverCard extends StatefulWidget {
  final String value;
  final String label;

  const _HoverCard({required this.value, required this.label});

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
        transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        margin: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _hovering
                  ? const Color.fromRGBO(
                      0,
                      0,
                      0,
                      0.12,
                    ) // Darker shadow on hover
                  : const Color.fromRGBO(0, 0, 0, 0.05), // Normal shadow
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: Color(0xFFF1F5F9), width: 1.0),
        ),
        child: Column(
          children: [
            Text(
              widget.value,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryLight,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              widget.label,
              style: TextStyle(
                color: AppColors.gray,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
