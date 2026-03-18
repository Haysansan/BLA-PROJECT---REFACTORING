import 'package:flutter/foundation.dart';

import '../../../../data/repositories/ride/ride_repository.dart';
import '../../../../model/ride/ride.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../states/ride_preference_state.dart';

///
/// ViewModel
/// Handles business logic and state management
/// - Observes the global RidePreferenceState
/// - Uses RideRepository to fetch rides matching the pref
/// - Computes matching rides based on pref and filter
///
class RidesSelectionViewModel extends ChangeNotifier {
  final RidePreferenceState _ridePreferenceState;
  final RideRepository _rideRepository;

  List<Ride> _matchingRides = [];
  bool _isLoading = false;
  String? _error;

  RidesSelectionViewModel(
    this._ridePreferenceState,
    this._rideRepository,
  ) {
    // Listen to the global state for changes
    _ridePreferenceState.addListener(_onPreferenceChanged);
    _loadMatchingRides();
  }

  void _onPreferenceChanged() {
    _loadMatchingRides();
  }

  Future<void> _loadMatchingRides() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final preference = _ridePreferenceState.selectedPreference;
      if (preference != null) {
        _matchingRides = await _rideRepository.filterRides(preference);
      } else {
        _matchingRides = [];
      }
    } catch (e) {
      _error = 'Error loading rides: $e';
      print(_error);
      _matchingRides = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  // Getters
  RidePreference? get currentPreference =>
      _ridePreferenceState.selectedPreference;
  List<Ride> get matchingRides => _matchingRides;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Update the current preference
  Future<void> updatePreference(RidePreference newPreference) async {
    await _ridePreferenceState.selectPreference(newPreference);
  }

  @override
  void dispose() {
    _ridePreferenceState.removeListener(_onPreferenceChanged);
    super.dispose();
  }
}
