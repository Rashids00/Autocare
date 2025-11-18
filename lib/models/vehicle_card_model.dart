enum VehicleStatus { inProgress, completed, approvalNeeded }

class VehicleModel {
  final String vehicleNumber;
  final String vehicleName;
  final String mileage;
  final String service;
  final VehicleStatus status;

  VehicleModel({
    required this.vehicleNumber,
    required this.vehicleName,
    required this.mileage,
    required this.service,
    required this.status,
  });
}