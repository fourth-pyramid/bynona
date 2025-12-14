part of 'profile_cubit.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  ProfileLoaded(this.user);
  final UserModel user;
}

class ProfileError extends ProfileState {
  ProfileError(this.message);
  final String message;
}

class ProfileUpdating extends ProfileState {}

class ProfileUpdated extends ProfileState {
  ProfileUpdated(this.user, this.message);
  final UserModel user;
  final String message;
}
