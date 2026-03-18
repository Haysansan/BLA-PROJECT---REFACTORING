import 'package:flutter/material.dart';

import '../../../../model/ride/ride.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import '../../../../utils/animations_util.dart' show AnimationUtils;
import '../../../theme/theme.dart';
import '../view_model/rides_selection_view_model.dart';
import 'ride_preference_modal.dart';
import 'rides_selection_header.dart';
import 'rides_selection_tile.dart';

///
/// MVVM architecture
/// Receives the ViewModel and uses it to manage state and handle events
///
class RideSelectionContent extends StatelessWidget {
  const RideSelectionContent({super.key, required this.viewModel});

  final RidesSelectionViewModel viewModel;

  void _onBackTap(BuildContext context) {
    Navigator.pop(context);
  }

  void _onFilterPressed() {
    // TODO: Implement filtering
  }

  void _onRideSelected(Ride ride) {
    // TODO: Handle ride selection
  }

  void _onPreferencePressed(BuildContext context) async {
    // 1 - Navigate to the ride preference picker
    RidePreference? newPreference = await Navigator.of(context)
        .push<RidePreference>(
          AnimationUtils.createRightToLeftRoute(
            RidePreferenceModal(
              initialPreference: viewModel.currentPreference,
            ),
          ),
        );

    // 2 - Update preference through the ViewModel
    if (newPreference != null) {
      await viewModel.updatePreference(newPreference);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: BlaSpacings.m,
          right: BlaSpacings.m,
          top: BlaSpacings.s,
        ),
        child: Column(
          children: [
            // Header with preference summary and buttons
            if (viewModel.currentPreference != null)
              RideSelectionHeader(
                ridePreference: viewModel.currentPreference!,
                onBackPressed: () => _onBackTap(context),
                onFilterPressed: _onFilterPressed,
                onPreferencePressed: () => _onPreferencePressed(context),
              ),
            if (viewModel.currentPreference != null)
              const SizedBox(height: 20),

            // Loading state
            if (viewModel.isLoading)
              const Expanded(
                child: Center(child: CircularProgressIndicator()),
              ),

            // Error state
            if (viewModel.error != null)
              Expanded(
                child: Center(
                  child: Text(
                    viewModel.error!,
                    style: BlaTextStyles.body.copyWith(
                      color: BlaColors.textNormal,
                    ),
                  ),
                ),
              ),

            // Empty state
            if (!viewModel.isLoading &&
                viewModel.error == null &&
                viewModel.matchingRides.isEmpty)
              Expanded(
                child: Center(
                  child: Text(
                    'No rides found',
                    style: BlaTextStyles.body.copyWith(
                      color: BlaColors.textLight,
                    ),
                  ),
                ),
              ),

            // Rides list
            if (!viewModel.isLoading &&
                viewModel.error == null &&
                viewModel.matchingRides.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: viewModel.matchingRides.length,
                  itemBuilder: (ctx, index) => RideSelectionTile(
                    ride: viewModel.matchingRides[index],
                    onPressed: () =>
                        _onRideSelected(viewModel.matchingRides[index]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
