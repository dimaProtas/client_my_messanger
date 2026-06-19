import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class FetchProfile extends ProfileEvent {}

class UpdateUsername extends ProfileEvent {
  final String newUsername;
  const UpdateUsername(this.newUsername);

  @override
  List<Object?> get props => [newUsername];
}
