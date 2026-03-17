import '../../../model/ride_pref/ride_pref.dart';

abstract class RidePreferenceRepository {
  /// read preference history
  Future<List<RidePreference>> getHistory();

  /// Add preference to history
  Future<void> addToHistory(RidePreference preference);

  /// Clear preference history
  Future<void> clearHistory();

  /// Get last preference
  Future<RidePreference?> getLastPreference();
}
