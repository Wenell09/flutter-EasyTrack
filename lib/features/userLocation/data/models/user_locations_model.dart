import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';

class UserLocationsModel {
  final String userId;
  final double latitude;
  final double longitude;
  UserLocationsModel({
    required this.userId,
    required this.latitude,
    required this.longitude,
  });

  factory UserLocationsModel.fromJson(Map<String, dynamic> json) {
    return UserLocationsModel(
      userId: json["user_id"] ?? "",
      latitude: json["latitude"] ?? 0.0,
      longitude: json["longitude"] ?? 0.0,
    );
  }

  UserLocationsEntity toEntity() {
    return UserLocationsEntity(
      userId: userId,
      latitude: latitude,
      longitude: longitude,
    );
  }
}
