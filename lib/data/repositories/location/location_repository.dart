import '../../../model/ride/locations.dart';

abstract class LocationRepository {
  /// Fetch all location
  Future<List<Location>> getLocations();

  /// Fetch location by country
  Future<List<Location>> getLocationsByCountry(Country country);

  /// Search location by name
  Future<List<Location>> searchLocations(String query);
}
