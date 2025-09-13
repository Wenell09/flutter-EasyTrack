import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:here_sdk/mapview.dart';

abstract class UserLocationRepository {
  Future<void> addLocationToDB(Map<String, dynamic> data);
  void startListeningLocation(
    HereMapController hereMapController,
    String userId,
  );
  Future<List<UserLocationsEntity>> getAllUserLocations();
  void getAllUsersMarker(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  );
  void getAllUsersMarkerLive(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  );
}
