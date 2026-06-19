import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/profile_repository.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _repository;

  ProfileBloc(this._repository) : super(ProfileInitial()) {
    on<FetchProfile>(_onFetchProfile);
    on<UpdateUsername>(_onUpdateUsername);
  }

  Future<void> _onFetchProfile(FetchProfile event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await _repository.getMyProfile();
    result.fold(
      (failure) => emit(const ProfileError('Failed to fetch profile')),
      (profile) => emit(ProfileLoaded(profile)),
    );
  }

  Future<void> _onUpdateUsername(UpdateUsername event, Emitter<ProfileState> emit) async {
    final result = await _repository.updateProfile(event.newUsername);
    result.fold(
      (failure) => emit(const ProfileError('Failed to update profile')),
      (profile) => emit(ProfileUpdateSuccess(profile)),
    );
  }
}
