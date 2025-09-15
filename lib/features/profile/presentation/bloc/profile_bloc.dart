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
      final user = await profileRepository.editProfile(
        email: event.email,
        firstName: event.firstName,
        lastName: event.lastName,
        middleName: event.middleName,
        phone: event.phone,
        avatarUrl: event.avatarUrl,
        birthDate: event.birthDate,
        country: event.country,
        gender: event.gender,
      );
      emit(ProfileSuccess(user: user));
    } catch (e) {
      emit(ProfileError(error: e.toString()));
    }
  }
}
