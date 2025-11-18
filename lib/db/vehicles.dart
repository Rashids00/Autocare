import 'package:autocare_client/models/vehicle_card_model.dart';

class VehiclesDB {
  static List<VehicleModel> vehicles = [
    VehicleModel(
      vehicleNumber: 'KA 01 AB 1234',
      vehicleName: 'Honda City',
      mileage: '45,000 km',
      service: 'Oil Change + Brake Service',
      status: VehicleStatus.inProgress,
    ),
    VehicleModel(
      vehicleNumber: 'TN 09 CD 5678',
      vehicleName: 'Royal Enfield',
      mileage: '12,000 km',
      service: 'General Service',
      status: VehicleStatus.completed,
    ),
    VehicleModel(
      vehicleNumber: 'KA 05 EF 9012',
      vehicleName: 'Maruti Swift',
      mileage: '78,000 km',
      service: 'Brake Replacement',
      status: VehicleStatus.approvalNeeded,
    ),
  ];
}
