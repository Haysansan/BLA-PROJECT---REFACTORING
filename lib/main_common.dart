import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repositories/location/location_repository.dart';
import 'data/repositories/location/location_repository_mock.dart';
import 'data/repositories/ride/ride_repository.dart';
import 'data/repositories/ride/ride_repository_mock.dart';
import 'data/repositories/ride_preference/ride_preference_repository.dart';
import 'data/repositories/ride_preference/ride_preference_repository_mock.dart';
import 'services/location_repository_service.dart';
import 'ui/screens/home/home_screen.dart';
import 'ui/states/ride_preference_state.dart';
import 'ui/theme/theme.dart';

/// Root widget with all repositories injected
class BlaBlaRootApp extends StatelessWidget {
  const BlaBlaRootApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the location repository service with mock repository
    LocationRepositoryService.initialize(LocationRepositoryMock());

    return MultiProvider(
      providers: [
        Provider<LocationRepository>(
          create: (context) => LocationRepositoryMock(),
        ),
        Provider<RideRepository>(
          create: (context) => RideRepositoryMock(),
        ),
        Provider<RidePreferenceRepository>(
          create: (context) => RidePreferenceRepositoryMock(),
        ),
        ChangeNotifierProvider<RidePreferenceState>(
          create: (context) {
            final ridePreferenceRepository =
                context.read<RidePreferenceRepository>();
            final state = RidePreferenceState(ridePreferenceRepository);
            // Initialize the state with history from repository
            state.initialize();
            return state;
          },
        ),
      ],
      child: const BlaBlaApp(),
    );
  }
}

class BlaBlaApp extends StatelessWidget {
  const BlaBlaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: blaTheme,
      home: const Scaffold(body: HomeScreen()),
    );
  }
}
