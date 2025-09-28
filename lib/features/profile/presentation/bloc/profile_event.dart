part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

final class ProfileGetUserEvent extends ProfileEvent {}

final class ProfileChangedEvent extends ProfileEvent {
  final String firstName;
  final String lastName;
  final String middleName;
  final String email;
  final String phone;
  final String country;
  final String birthDate;
  final int? gender;
  final String? avatarUrl;
  final File? avatarFile;
  final bool deleteAvatar;

  const ProfileChangedEvent({
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.email,
    required this.phone,
    required this.country,
    required this.birthDate,
    required this.gender,
    this.avatarUrl,
    this.avatarFile,
    this.deleteAvatar = false,
  });
  @override
  List<Object?> get props => [
    email,
    firstName,
    lastName,
    middleName,
    phone,
    avatarFile,
    deleteAvatar,
    avatarUrl,
    birthDate,
    country,
    gender,
  ];
}

final class ProfileEditUserEvent extends ProfileEvent {
  final String email;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String? phone;
  final File? avatarFile;
  final String? avatarUrl;
  final bool deleteAvatar;
  final String? birthDate;
  final String? country;
  final String? gender;

  const ProfileEditUserEvent({
    required this.email,
    required this.deleteAvatar,
    this.firstName,
    this.lastName,
    this.middleName,
    this.phone,
    this.avatarFile,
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
    avatarFile,
    deleteAvatar,
    avatarUrl,
    birthDate,
    country,
    gender,
  ];
}

final class ProfileSignOutEvent extends ProfileEvent {}

final class ProfileSignInEvent extends ProfileEvent {}
