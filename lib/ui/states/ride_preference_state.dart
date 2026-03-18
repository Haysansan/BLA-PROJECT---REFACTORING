import 'package:flutter/foundation.dart';

import '../../data/repositories/ride_preference/ride_preference_repository.dart';
import '../../model/ride_pref/ride_pref.dart';

///
/// Global state for managing ride preferences
/// - Tracks the currently selected pref
/// - Manages the pref history using the repo
///
class RidePreferenceState extends ChangeNotifier {
  final RidePreferenceRepository _repository;

  RidePreference? _selectedPreference;
  List<RidePreference> _history = [];
  bool _isLoading = false;

  RidePreferenceState(this._repository);

  // Getters
  RidePreference? get selectedPreference => _selectedPreference;
  List<RidePreference> get history => _history;
  bool get isLoading => _isLoading;

  /// Initialize the state by loading history from repo
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      _history = await _repository.getHistory();
      _selectedPreference = await _repository.getLastPreference();
    } catch (e) {
      print('Error initializing ride preference state: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Select a preference and add it to history
  Future<void> selectPreference(RidePreference preference) async {
    // Only update if different from current
    if (_selectedPreference != preference) {
      _selectedPreference = preference;

      try {
        await _repository.addToHistory(preference);
        _history = await _repository.getHistory();
      } catch (e) {
        print('Error selecting preference: $e');
      }

      notifyListeners();
    }
  }

  /// Clear the history
  Future<void> clearHistory() async {
    try {
      await _repository.clearHistory();
      _history = [];
      _selectedPreference = null;
    } catch (e) {
      print('Error clearing history: $e');
    }

    notifyListeners();
  }
}
