import 'package:flutter_easy_track/features/userLocation/domain/repositories/user_location_repository.dart';
import 'package:here_sdk/mapview.dart';

class GetStartListeningLocationUseCase {
  final UserLocationRepository userLocationRepository;
  GetStartListeningLocationUseCase(this.userLocationRepository);

  void execute(HereMapController hereMapController, String userId) {
    userLocationRepository.startListeningLocation(hereMapController, userId);
  }
}
