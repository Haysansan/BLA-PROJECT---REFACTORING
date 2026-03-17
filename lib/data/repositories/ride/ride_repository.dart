import '../../../model/ride/locations.dart';
import '../../../model/ride/ride.dart';
import '../../../model/ride_pref/ride_pref.dart';

abstract class RideRepository {
  /// Fetch all rides availablee
  Future<List<Ride>> getRides();

  /// Fetch rides by preference
  Future<List<Ride>> filterRides(RidePreference preference);

  /// Fetch ride by ID
  Future<Ride?> getRideById(String id);

  /// Search rides by departure and arrival location
  Future<List<Ride>> searchRides({
    required Location departure,
    required Location arrival,
    required DateTime departureDate,
  });
}
