part of 'user_locations_bloc.dart';

class UserLocationsEvent {}

class AddUserLocations extends UserLocationsEvent {
  final Map<String, dynamic> data;
  AddUserLocations({required this.data});
}

class GetAllUserLocations extends UserLocationsEvent {}
