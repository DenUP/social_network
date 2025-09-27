import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String? firstName;
  final String? lastName;
  final String? middleName;
  final String email;
  final String? phone;
  final String? avatarUrl;
  final String? birthDate;
  final String? gender;
  final String? country;
  final String? createdAt;
  final String? updatedAt;
  final String? deletedAt;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.middleName,
    required this.email,
    required this.phone,
    required this.avatarUrl,
    required this.birthDate,
    required this.gender,
    required this.country,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
  });

  @override
  List<Object?> get props => [
    id,
    firstName,
    lastName,
    middleName,
    email,
    phone,
    avatarUrl,
    birthDate,
    gender,
    country,
    createdAt,
    updatedAt,
    deletedAt,
  ];
}
