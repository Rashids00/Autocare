import 'dart:ui';
import 'package:autocare_client/models/vehicle_card_model.dart';
import 'package:autocare_client/screens/jobcard/job_card_screen.dart';
import 'package:autocare_client/theme/app_theme.dart';
import 'package:flutter/material.dart';

class VehicleCard extends StatefulWidget {
  final VehicleModel vehicle;

  const VehicleCard({super.key, required this.vehicle});

  @override
  State<VehicleCard> createState() => _VehicleCardState();
}

class _VehicleCardState extends State<VehicleCard> {
  bool _hovering = false;

  LinearGradient _getCardGradient(VehicleStatus status) {
    switch (status) {
      case VehicleStatus.inProgress:
        return AppColors.lightGradient;
      case VehicleStatus.completed:
        return AppColors.successGradient;
      case VehicleStatus.approvalNeeded:
        return AppColors.accentGradient;
    }
  }

  String _getStatusLabel(VehicleStatus status) {
    switch (status) {
      case VehicleStatus.inProgress:
        return 'In Progress';
      case VehicleStatus.completed:
        return 'Completed';
      case VehicleStatus.approvalNeeded:
        return 'Approval Needed';
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _getCardGradient(widget.vehicle.status);
    final statusLabel = _getStatusLabel(widget.vehicle.status);

    return GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => JobCardScreen(vehicle: widget.vehicle),
      ),
    );
  },
    child: MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.ease,
        transform: Matrix4.translationValues(0, _hovering ? -4 : 0, 0),
        padding: const EdgeInsets.all(25),
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: _hovering
              ? const [
                  BoxShadow(
                    color: Color.fromRGBO(99, 102, 241, 0.365),
                    offset: Offset(0, 16),
                    blurRadius: 35,
                  ),
                ]
              : const [
                  BoxShadow(
                    color: Color.fromRGBO(99, 102, 241, 0.3),
                    offset: Offset(0, 8),
                    blurRadius: 25,
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.vehicle.vehicleNumber,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            statusLabel,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: widget.vehicle.vehicleName,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  const TextSpan(
                    text: ' • ',
                    style: TextStyle(color: AppColors.white),
                  ),
                  TextSpan(
                    text: widget.vehicle.mileage,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.vehicle.service,
              style: const TextStyle(color: AppColors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
