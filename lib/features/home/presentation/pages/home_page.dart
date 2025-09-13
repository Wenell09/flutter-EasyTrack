import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easy_track/features/userLocation/presentation/bloc/user_location/user_locations_bloc.dart';
import 'package:flutter_easy_track/features/maps/presentation/pages/maps_page.dart';

class HomePage extends StatelessWidget {
  final String userId;
  const HomePage({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<UserLocationsBloc, UserLocationsState>(
        listener: (context, state) {
          if (state is UserLocationsLoaded) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) =>
                    MapsPage(userId: userId, data: state.data),
              ),
            );
          }
        },
        child: BlocBuilder<UserLocationsBloc, UserLocationsState>(
          builder: (context, state) {
            if (state is UserLocationsLoading) {
              return const Center(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(color: Colors.blueGrey),
                      Text("memuat lokasi semua user...."),
                    ],
                  ),
                ),
              );
            } else if (state is UserLocationsLoaded) {
              return Center(
                child: Center(
                  child: Text(
                    "berhasil mendapatkan lokasi semua user:${state.data.length} user!",
                  ),
                ),
              );
            }
            return const Center(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.blueGrey),
                    Text("memuat lokasi semua user...."),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
