part of 'user_marker_bloc.dart';

class UserMarkerEvent {}

final class GetStartListeningLocation extends UserMarkerEvent {
  HereMapController hereMapController;
  final String userId;
  GetStartListeningLocation({
    required this.hereMapController,
    required this.userId,
  });
}

final class GetAllUsersMarkerLive extends UserMarkerEvent {
  HereMapController hereMapController;
  List<UserLocationsEntity> data;

  GetAllUsersMarkerLive({required this.hereMapController, required this.data});
}
