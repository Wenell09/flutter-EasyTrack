import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easy_track/features/auth/data/datasources/auth_data_source.dart';
import 'package:flutter_easy_track/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_easy_track/features/auth/domain/usecases/login_use_case.dart';
import 'package:flutter_easy_track/features/auth/presentation/pages/auth_page.dart';
import 'package:flutter_easy_track/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_easy_track/features/userLocation/data/datasources/user_location_data_source.dart';
import 'package:flutter_easy_track/features/userLocation/data/repositories/user_location_repository_impl.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/add_user_location_use_case.dart';
import 'package:flutter_easy_track/features/location/domain/usecases/get_current_location_use_case.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_all_user_locations_use_case.dart';
import 'package:flutter_easy_track/features/hereMaps/cubit/here_maps_cubit.dart';
import 'package:flutter_easy_track/features/location/data/datasources/location_data_source.dart';
import 'package:flutter_easy_track/features/location/data/repositories/location_repository_impl.dart';
import 'package:flutter_easy_track/features/location/domain/usecases/get_location_use_case.dart';
import 'package:flutter_easy_track/features/location/presentation/bloc/location_bloc.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_all_users_location_marker_live_use_case.dart';
import 'package:flutter_easy_track/features/userLocation/domain/usecases/get_start_listening_location_use_case.dart';
import 'package:flutter_easy_track/features/userLocation/presentation/bloc/user_location/user_locations_bloc.dart';
import 'package:flutter_easy_track/features/maps/data/datasources/maps_data_source.dart';
import 'package:flutter_easy_track/features/maps/data/repositories/maps_repository_impl.dart';
import 'package:flutter_easy_track/features/maps/domain/usecases/get_maps_use_case.dart';
import 'package:flutter_easy_track/features/maps/presentation/bloc/maps_bloc.dart';
import 'package:flutter_easy_track/features/userLocation/presentation/bloc/user_marker/user_marker_bloc.dart';
import 'package:flutter_easy_track/private/database.dart';
import 'package:flutter_easy_track/private/here_maps_sdk.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Database().init();
  HereMapsSdk().initializeHERESDK();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              AuthBloc(LoginUseCase(AuthRepositoryImpl(AuthDataSource()))),
        ),
        BlocProvider(
          create: (context) =>
              MapsBloc(GetMapsUseCase(MapsRepositoryImpl(MapsDataSource()))),
        ),
        BlocProvider(
          create: (context) => LocationBloc(
            GetLocationUseCase(LocationRepositoryImpl(LocationDataSource())),
            GetCurrentLocationUseCase(
              LocationRepositoryImpl(LocationDataSource()),
            ),
          )..add(GetLocation()),
        ),
        BlocProvider(
          create: (context) => UserLocationsBloc(
            GetAllUserLocationsUseCase(
              UserLocationRepositoryImpl(UserLocationDataSource()),
            ),
            AddUserLocationUseCase(
              UserLocationRepositoryImpl(UserLocationDataSource()),
            ),
          ),
        ),
        BlocProvider(
          create: (context) => UserMarkerBloc(
            GetStartListeningLocationUseCase(
              UserLocationRepositoryImpl(UserLocationDataSource()),
            ),
            GetAllUsersLocationMarkerLiveUseCase(
              UserLocationRepositoryImpl(UserLocationDataSource()),
            ),
          ),
        ),
        BlocProvider(create: (context) => HereMapsCubit()),
      ],
      child: MaterialApp(
        title: "EasyTrack",
        debugShowCheckedModeBanner: false,
        home: AuthPage(),
      ),
    );
  }
}
