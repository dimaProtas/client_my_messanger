import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String phoneNumber;
  final String username;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProfileEntity({
    required this.id,
    required this.phoneNumber,
    required this.username,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, phoneNumber, username, createdAt, updatedAt];
}
