import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/features/userLocation/domain/repositories/user_location_repository.dart';

class GetAllUserLocationsUseCase {
  final UserLocationRepository userLocationRepository;
  GetAllUserLocationsUseCase(this.userLocationRepository);

  Future<List<UserLocationsEntity>> execute() async {
    final data = await userLocationRepository.getAllUserLocations();
    return data;
  }
}
