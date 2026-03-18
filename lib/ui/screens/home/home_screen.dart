import 'package:blabla/ui/screens/home/view_model/home_model.dart';
import 'package:blabla/ui/screens/home/widgets/home_content.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../states/ride_preference_state.dart';

///
/// This screen allows user to:
/// - Enter his/her ride preference and launch a search on it
/// - Or select a last entered ride preferences and launch a search on it
///
/// MVVM architecture:
/// - Home_Screen: Manages the ViewModel and provides it to the content
/// - Home_View_Model: Handles business logic and observes global state
/// - Home_Content: Renders the UI and delegates to the ViewModel
///
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the global RidePreferenceState
    final ridePreferenceState = context.read<RidePreferenceState>();

    // Create the ViewModel with the global state
    final viewModel = HomeViewModel(ridePreferenceState);

    // Provide the ViewModel and listen for changes
    return ChangeNotifierProvider<HomeViewModel>(
      create: (_) => viewModel,
      child: Consumer<HomeViewModel>(
        builder: (context, viewModel, child) {
          return HomeContent(viewModel: viewModel);
        },
      ),
    );
  }
}
