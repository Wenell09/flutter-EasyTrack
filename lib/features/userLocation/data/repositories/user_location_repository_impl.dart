import 'package:flutter_easy_track/features/userLocation/data/datasources/user_location_data_source.dart';
import 'package:flutter_easy_track/features/userLocation/data/models/user_locations_model.dart';
import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/domain/repositories/user_location_repository.dart';
import 'package:here_sdk/mapview.dart';

class UserLocationRepositoryImpl implements UserLocationRepository {
  final UserLocationDataSource userLocationDataSource;
  UserLocationRepositoryImpl(this.userLocationDataSource);

  @override
  Future<void> addLocationToDB(Map<String, dynamic> data) async {
    await userLocationDataSource.addLocationToDB(data);
  }

  @override
  Future<List<UserLocationsEntity>> getAllUserLocations() async {
    final data = await userLocationDataSource.getAllUserLocations();
    return data
        .map((json) => UserLocationsModel.fromJson(json).toEntity())
        .toList();
  }

  @override
  void getAllUsersMarker(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  ) {
    userLocationDataSource.getAllUsersMarker(hereMapController, data);
  }

  @override
  void getAllUsersMarkerLive(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  ) {
    userLocationDataSource.getAllUsersMarkerLive(hereMapController, data);
  }

  @override
  void startListeningLocation(
    HereMapController hereMapController,
    String userId,
  ) {
    userLocationDataSource.startListeningLocation(hereMapController, userId);
  }
}
