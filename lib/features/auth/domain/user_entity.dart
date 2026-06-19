import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String phoneNumber;
  final String username;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.phoneNumber,
    required this.username,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, phoneNumber, username, createdAt];
}
