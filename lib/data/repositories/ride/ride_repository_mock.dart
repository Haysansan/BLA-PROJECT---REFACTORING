import '../../dummy_data.dart';
import '../../../model/ride/locations.dart';
import '../../../model/ride/ride.dart';
import '../../../model/ride_pref/ride_pref.dart';
import 'ride_repository.dart';

class RideRepositoryMock implements RideRepository {
  final List<Ride> _rides = fakeRides;

  @override
  Future<List<Ride>> getRides() async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _rides;
    });
  }

  @override
  Future<List<Ride>> filterRides(RidePreference preference) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _rides
          .where(
            (ride) =>
                ride.departureLocation == preference.departure &&
                ride.arrivalLocation == preference.arrival &&
                ride.availableSeats >= preference.requestedSeats,
          )
          .toList();
    });
  }

  @override
  Future<Ride?> getRideById(String id) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      try {
        return _rides.firstWhere((ride) => ride.hashCode.toString() == id);
      } catch (e) {
        return null;
      }
    });
  }

  @override
  Future<List<Ride>> searchRides({
    required Location departure,
    required Location arrival,
    required DateTime departureDate,
  }) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _rides
          .where(
            (ride) =>
                ride.departureLocation == departure &&
                ride.arrivalLocation == arrival &&
                ride.departureDate.day == departureDate.day &&
                ride.departureDate.month == departureDate.month &&
                ride.departureDate.year == departureDate.year,
          )
          .toList();
    });
  }
}
