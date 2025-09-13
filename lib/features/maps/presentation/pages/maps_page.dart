import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easy_track/features/hereMaps/cubit/here_maps_cubit.dart';
import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/presentation/bloc/user_location/user_locations_bloc.dart';
import 'package:flutter_easy_track/features/location/presentation/bloc/location_bloc.dart';
import 'package:flutter_easy_track/features/maps/presentation/bloc/maps_bloc.dart';
import 'package:flutter_easy_track/features/userLocation/presentation/bloc/user_marker/user_marker_bloc.dart';
import 'package:here_sdk/mapview.dart';

class MapsPage extends StatelessWidget {
  final String userId;
  final List<UserLocationsEntity> data;
  const MapsPage({super.key, required this.userId, required this.data});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocBuilder<LocationBloc, LocationState>(
          builder: (context, state) {
            if (state.locationEntity.latitude == 0 &&
                state.locationEntity.longitude == 0) {
              return const Center(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Colors.blueGrey),
                      Text("memuat maps...."),
                    ],
                  ),
                ),
              );
            }
            return HereMap(
              onMapCreated: (mapController) {
                context.read<MapsBloc>().add(
                  GetMaps(
                    hereMapController: mapController,
                    locationEntity: state.locationEntity,
                  ),
                );
                context.read<HereMapsCubit>().getController(mapController);
                context.read<UserLocationsBloc>().add(
                  AddUserLocations(
                    data: {
                      "user_id": userId,
                      "latitude": state.locationEntity.latitude,
                      "longitude": state.locationEntity.longitude,
                    },
                  ),
                );
                context.read<UserMarkerBloc>().add(
                  GetStartListeningLocation(
                    hereMapController: mapController,
                    userId: userId,
                  ),
                );
                context.read<UserMarkerBloc>().add(
                  GetAllUsersMarkerLive(
                    hereMapController: mapController,
                    data: data,
                  ),
                );
              },
            );
          },
        ),
        floatingActionButton: BlocBuilder<LocationBloc, LocationState>(
          builder: (context, state) {
            if (state.locationEntity.latitude == 0 &&
                state.locationEntity.longitude == 0) {
              return Container();
            }
            return BlocBuilder<HereMapsCubit, HereMapsState>(
              builder: (context, hereState) {
                return FloatingActionButton(
                  backgroundColor: Colors.blueGrey,
                  onPressed: () => context.read<LocationBloc>().add(
                    GetCurrentLocation(
                      hereMapController: hereState.hereMapController!,
                      locationEntity: state.locationEntity,
                    ),
                  ),
                  child: Icon(Icons.my_location, color: Colors.white),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
