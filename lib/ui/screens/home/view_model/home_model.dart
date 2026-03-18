import 'package:flutter/foundation.dart';

import '../../../../model/ride_pref/ride_pref.dart';
import '../../../states/ride_preference_state.dart';

///
/// ViewModel
/// Handles business logic and state management for the home screen
/// - Observes the global RidePreferenceState
/// - Provides current preference and history to the view
/// - Handles pref selection
///
class HomeViewModel extends ChangeNotifier {
  final RidePreferenceState _ridePreferenceState;

  HomeViewModel(this._ridePreferenceState) {
    // Listen to the global state on changes
    _ridePreferenceState.addListener(_onStateChanged);
  }

  void _onStateChanged() {
    notifyListeners();
  }

  // Getters
  RidePreference? get currentPreference =>
      _ridePreferenceState.selectedPreference;
  List<RidePreference> get history => _ridePreferenceState.history;
  bool get isLoading => _ridePreferenceState.isLoading;

  /// Select a preference
  Future<void> selectPreference(RidePreference preference) async {
    await _ridePreferenceState.selectPreference(preference);
  }

  @override
  void dispose() {
    _ridePreferenceState.removeListener(_onStateChanged);
    super.dispose();
  }
}
