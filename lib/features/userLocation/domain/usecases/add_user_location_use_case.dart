import 'package:flutter_easy_track/features/userLocation/domain/repositories/user_location_repository.dart';

class AddUserLocationUseCase {
  final UserLocationRepository userLocationRepository;
  AddUserLocationUseCase(this.userLocationRepository);

  Future<void> execute(Map<String, dynamic> data) async {
    await userLocationRepository.addLocationToDB(data);
  }
}
