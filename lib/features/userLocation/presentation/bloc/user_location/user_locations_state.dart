part of 'user_locations_bloc.dart';

class UserLocationsState {}

final class UserLocationsInitial extends UserLocationsState {}

final class UserLocationsLoading extends UserLocationsState {}

final class UserLocationsLoaded extends UserLocationsState {
  final List<UserLocationsEntity> data;
  UserLocationsLoaded({required this.data});
}

final class UserLocationsAddSuccess extends UserLocationsState {}

final class UserLocationsError extends UserLocationsState {}
