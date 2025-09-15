part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

final class ProfileGetUserEvent extends ProfileEvent {}

final class ProfileEditUserEvent extends ProfileEvent {
  final String email;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? phone;
  final String? avatarUrl;
  final String? birthDate;
  final String? country;
  final String? gender;

  const ProfileEditUserEvent({
    required this.email,
    this.firstName,
    this.lastName,
    this.middleName,
    this.phone,
    this.avatarUrl,
    this.birthDate,
    this.country,
    this.gender,
  });

  @override
  List<Object?> get props => [
    email,
    firstName,
    lastName,
    middleName,
    phone,
    avatarUrl,
    birthDate,
    country,
    gender,
  ];
}
