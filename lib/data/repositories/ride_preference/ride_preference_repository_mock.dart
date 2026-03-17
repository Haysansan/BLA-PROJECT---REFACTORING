import '../../../model/ride_pref/ride_pref.dart';
import 'ride_preference_repository.dart';

class RidePreferenceRepositoryMock implements RidePreferenceRepository {
  final List<RidePreference> _history = [];

  @override
  Future<List<RidePreference>> getHistory() async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return List.unmodifiable(_history);
    });
  }

  @override
  Future<void> addToHistory(RidePreference preference) async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      _history.add(preference);
    });
  }

  @override
  Future<void> clearHistory() async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      _history.clear();
    });
  }

  @override
  Future<RidePreference?> getLastPreference() async {
    return Future.delayed(const Duration(milliseconds: 300), () {
      return _history.isNotEmpty ? _history.last : null;
    });
  }
}
