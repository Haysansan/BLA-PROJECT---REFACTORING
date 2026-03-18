import '../data/repositories/location/location_repository.dart';

////
///   This service handles:
///   - The list of available rides
///
class LocationRepositoryService {
  static late LocationRepository _instance;

  static LocationRepository get instance => _instance;

  static void initialize(LocationRepository repository) {
    _instance = repository;
  }
}
