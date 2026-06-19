import 'package:equatable/equatable.dart';

class ContactEntity extends Equatable {
  final String id;
  final String userId; // The owner of the contact
  final String contactUserId;
  final String username;
  final String phoneNumberMasked;
  final DateTime createdAt;

  const ContactEntity({
    required this.id,
    required this.userId,
    required this.contactUserId,
    required this.username,
    required this.phoneNumberMasked,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, userId, contactUserId, username, phoneNumberMasked, createdAt];
}
