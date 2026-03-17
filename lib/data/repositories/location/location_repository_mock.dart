import '../../dummy_data.dart';
import '../../../model/ride/locations.dart';
import 'location_repository.dart';

class LocationRepositoryMock implements LocationRepository {
  final List<Location> _locations = fakeLocations;

  @override
  Future<List<Location>> getLocations() async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _locations;
    });
  }

  @override
  Future<List<Location>> getLocationsByCountry(Country country) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _locations.where((location) => location.country == country).toList();
    });
  }

  @override
  Future<List<Location>> searchLocations(String query) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      final lowerQuery = query.toLowerCase();
      return _locations
          .where((location) => location.name.toLowerCase().contains(lowerQuery))
          .toList();
    });
  }
}
