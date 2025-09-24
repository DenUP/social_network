import 'dart:io';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_your_tales/features/auth/domain/entity/user.dart';
import 'package:share_your_tales/features/profile/domain/repository/profile_repository.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository profileRepository;
  ProfileBloc({required this.profileRepository}) : super(ProfileInitial()) {
    on<ProfileEvent>((event, emit) {});
    on<ProfileGetUserEvent>(_onGetUser);
    on<ProfileEditUserEvent>(_onEditUser);
    on<ProfileChangedEvent>(_onProfileChanged);
    on<ProfileSignOutEvent>(_onSignOut);
    on<ProfileSignInEvent>(_onSignIn);
  }

  void _onProfileChanged(
    ProfileChangedEvent event,
    Emitter<ProfileState> emit,
  ) {
    if (state is! ProfileSuccess) return;

    final currentUser = (state as ProfileSuccess).user;

    final hasChanges =
        event.firstName != (currentUser.firstName ?? '') ||
        event.lastName != (currentUser.lastName ?? '') ||
        event.middleName != (currentUser.middleName ?? '') ||
        event.email != currentUser.email ||
        event.phone != (currentUser.phone ?? '') ||
        event.country != (currentUser.country ?? '') ||
        event.birthDate != (currentUser.birthDate ?? '') ||
        (event.gender == 1 && currentUser.gender != 'MALE') ||
        (event.gender == 2 && currentUser.gender != 'FEMALE') ||
        event.avatarFile != null ||
        event.deleteAvatar ||
        event.avatarUrl != currentUser.avatarUrl;

    emit(ProfileSuccess(user: currentUser, hasChanges: hasChanges));
  }

  Future<void> _onGetUser(
    ProfileGetUserEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final user = await profileRepository.getUser();
      if (user == null) {
        emit(ProfileError(error: 'User == null'));
      } else {
        emit(ProfileSuccess(user: user));
      }
    } catch (e) {
      emit(ProfileError(error: e.toString()));
    }
  }

  Future<void> _onEditUser(
    ProfileEditUserEvent event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      String? avatarUrl;

      if (event.deleteAvatar &&
          event.avatarUrl != null &&
          event.avatarUrl!.isNotEmpty) {
        print('Delete file');
        await profileRepository.delImageUrl(event.avatarUrl!);
        avatarUrl = null;
      } else if (event.avatarFile != null) {
        print('Upload avatar');
        avatarUrl = await profileRepository.uploadAvatar(event.avatarFile!);
      }
      final user = await profileRepository.editProfile(
        email: event.email,
        firstName: event.firstName,
        lastName: event.lastName,
        middleName: event.middleName,
        phone: event.phone,
        avatarUrl: avatarUrl,
        birthDate: event.birthDate,
        country: event.country,
        gender: event.gender,
      );
      emit(ProfileSuccess(user: user));
    } catch (e) {
      print(e);
      emit(ProfileError(error: e.toString()));
    }
  }

  void _onSignOut(ProfileSignOutEvent event, Emitter<ProfileState> emit) {
    emit(ProfileInitial());
  }

  Future<void> _onSignIn(
    ProfileSignInEvent event,
    Emitter<ProfileState> emit,
  ) async {
    add(ProfileGetUserEvent());
  }
}
