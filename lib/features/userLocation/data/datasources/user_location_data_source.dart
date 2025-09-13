import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easy_track/features/userLocation/domain/entities/user_locations_entity.dart';
import 'package:flutter_easy_track/private/database.dart';
import 'package:here_sdk/core.dart';
import 'package:here_sdk/mapview.dart';
import 'package:location/location.dart' as loc;

class UserLocationDataSource {
  loc.Location location = loc.Location();
  MapMarker? _userMarker;
  MapMarker? _redDotMarker;
  final Map<String, List<MapMarker>> _userMarkers = {};

  void startListeningLocation(
    HereMapController hereMapController,
    String userId,
  ) async {
    location.onLocationChanged.listen((loc.LocationData locationData) async {
      if (locationData.latitude == null || locationData.longitude == null) {
        return;
      }
      final geoCoordinates = GeoCoordinates(
        locationData.latitude!,
        locationData.longitude!,
      );
      if (_userMarker != null) {
        hereMapController.mapScene.removeMapMarker(_userMarker!);
      }
      if (_redDotMarker != null) {
        hereMapController.mapScene.removeMapMarker(_redDotMarker!);
      }
      _userMarker = await drawPin(hereMapController, 0, geoCoordinates);
      _redDotMarker = await drawRedDot(hereMapController, 1, geoCoordinates);

      await addLocationToDB({
        "user_id": userId,
        "latitude": geoCoordinates.latitude,
        "longitude": geoCoordinates.longitude,
      });
    });
  }

  Future<void> getAllUsersMarker(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  ) async {
    final Map<String, List<UserLocationsEntity>> groupedByLocation = {};
    // Group users berdasarkan lat+long
    for (var u in data) {
      final key = "${u.latitude}_${u.longitude}";
      groupedByLocation.putIfAbsent(key, () => []).add(u);
    }
    for (var entry in groupedByLocation.entries) {
      final usersAtSameLocation = entry.value;
      final center = GeoCoordinates(
        usersAtSameLocation.first.latitude,
        usersAtSameLocation.first.longitude,
      );
      for (int i = 0; i < usersAtSameLocation.length; i++) {
        final user = usersAtSameLocation[i];
        // hapus marker lama sebelum bikin baru
        if (_userMarkers.containsKey(user.userId)) {
          for (var marker in _userMarkers[user.userId]!) {
            hereMapController.mapScene.removeMapMarker(marker);
          }
        }
        // Spiderfier offset: kalau >1 user di lokasi sama, buat melingkar
        final coords = applySpiderfyOffset(
          center,
          i,
          usersAtSameLocation.length,
          5.0,
        );
        final pinMarker = await drawPin(hereMapController, 0, coords);
        final dotMarker = await drawRedDot(hereMapController, 1, coords);
        // simpan marker baru agar bisa dihapus nanti
        _userMarkers[user.userId] = [pinMarker, dotMarker];
      }
    }
  }

  void getAllUsersMarkerLive(
    HereMapController hereMapController,
    List<UserLocationsEntity> data,
  ) async {
    Future.doWhile(() async {
      try {
        await getAllUsersMarker(hereMapController, data);
      } catch (e) {
        debugPrint("Error get all user locations live: $e");
      }
      await Future.delayed(const Duration(seconds: 5));
      return true; // repeat loop
    });
  }

  Future<void> addLocationToDB(Map<String, dynamic> data) async {
    final dataUsers = await Database.supabase
        .from("user_locations")
        .select()
        .eq("user_id", data["user_id"]);
    if (dataUsers.isEmpty) {
      await Database.supabase.from("user_locations").insert({
        "user_id": data["user_id"],
        "latitude": data["latitude"],
        "longitude": data["longitude"],
      });
      debugPrint("add users locations success:$data");
    } else {
      await Database.supabase
          .from("user_locations")
          .update({
            "latitude": data["latitude"],
            "longitude": data["longitude"],
          })
          .eq("user_id", data["user_id"]);
      debugPrint("updated users locations success:$data");
    }
  }

  Future<List<dynamic>> getAllUserLocations() async {
    final data = await Database.supabase.from("user_locations").select();
    debugPrint("results all data user locations:$data");
    return data;
  }

  Future<MapMarker> drawPin(
    HereMapController hereMapController,
    int drawOrder,
    GeoCoordinates geoCoordinates,
  ) async {
    ByteData fileData = await rootBundle.load("assets/poi.png");
    Uint8List pixelData = fileData.buffer.asUint8List();
    MapImage mapImage = MapImage.withPixelDataAndImageFormat(
      pixelData,
      ImageFormat.png,
    );
    Anchor2D anchor2d = Anchor2D.withHorizontalAndVertical(0.5, 1);
    MapMarker mapMarker = MapMarker.withAnchor(
      geoCoordinates,
      mapImage,
      anchor2d,
    );
    mapMarker.drawOrder = drawOrder;

    hereMapController.mapScene.addMapMarker(mapMarker);
    return mapMarker;
  }

  Future<MapMarker> drawRedDot(
    HereMapController hereMapController,
    int drawOrder,
    GeoCoordinates geoCoordinates,
  ) async {
    ByteData fileData = await rootBundle.load("assets/circle.png");
    Uint8List pixelData = fileData.buffer.asUint8List();
    MapImage mapImage = MapImage.withPixelDataAndImageFormat(
      pixelData,
      ImageFormat.png,
    );
    MapMarker mapMarker = MapMarker(geoCoordinates, mapImage);
    mapMarker.drawOrder = drawOrder;

    hereMapController.mapScene.addMapMarker(mapMarker);
    return mapMarker;
  }

  GeoCoordinates applySpiderfyOffset(
    GeoCoordinates center,
    int index,
    int total,
    double radiusInMeters,
  ) {
    if (total == 1) return center;

    double angle = (2 * pi / total) * index;

    double earthRadius = 6378137.0; // meter

    double deltaLat = (radiusInMeters / earthRadius) * (180 / pi);
    double deltaLon =
        (radiusInMeters / earthRadius) *
        (180 / pi) /
        cos(center.latitude * pi / 180);

    double newLat = center.latitude + deltaLat * sin(angle);
    double newLon = center.longitude + deltaLon * cos(angle);

    return GeoCoordinates(newLat, newLon);
  }
}
