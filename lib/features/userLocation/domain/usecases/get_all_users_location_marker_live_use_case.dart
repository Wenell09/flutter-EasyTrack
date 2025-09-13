import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/domain/repositories/user_location_repository.dart';
import 'package:here_sdk/mapview.dart';

class GetAllUsersLocationMarkerLiveUseCase {
  final UserLocationRepository userLocationRepository;

  GetAllUsersLocationMarkerLiveUseCase(this.userLocationRepository);

  void execute(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  ) {
    userLocationRepository.getAllUsersMarkerLive(hereMapController, data);
  }
}
