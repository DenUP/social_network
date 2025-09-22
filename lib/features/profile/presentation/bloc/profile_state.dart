part of 'profile_bloc.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object> get props => [];
}

final class ProfileInitial extends ProfileState {}

final class ProfileSuccess extends ProfileState {
  final User user;
  final bool hasChanges;

  const ProfileSuccess({required this.user, this.hasChanges = false});

  @override
  List<Object> get props => [user, hasChanges];
}

final class ProfileError extends ProfileState {
  final String error;

  const ProfileError({required this.error});

  @override
  List<Object> get props => [error];
}
