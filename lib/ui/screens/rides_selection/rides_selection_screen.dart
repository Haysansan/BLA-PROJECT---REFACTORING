import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/ride/ride_repository.dart';
import '../../states/ride_preference_state.dart';
import 'view_model/rides_selection_view_model.dart';
import 'widgets/ride_selection_content.dart';

///
/// The Ride Selection screen allows user to select a ride, once ride preferences have been defined.
/// The screen also allow user to:
///  - re-define the ride preferences
///  - activate some filters.
///
/// MVVM architecture:
/// - Rides_Selection_Screen: Manages the ViewModel and provides it to the content
/// - Rides_Selection_ViewModel: Handles business logic and observes global state
/// - Ride_Selection_Content: Renders the UI and delegates to the ViewModel
///
class RidesSelectionScreen extends StatelessWidget {
  const RidesSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get global dependencies
    final ridePreferenceState = context.read<RidePreferenceState>();
    final rideRepository = context.read<RideRepository>();

    // Create the ViewModel with global dependencies
    final viewModel = RidesSelectionViewModel(
      ridePreferenceState,
      rideRepository,
    );

    // Provide the ViewModel and listen for changes
    return ChangeNotifierProvider<RidesSelectionViewModel>(
      create: (_) => viewModel,
      child: Consumer<RidesSelectionViewModel>(
        builder: (context, viewModel, child) {
          return RideSelectionContent(viewModel: viewModel);
        },
      ),
    );
  }
}
