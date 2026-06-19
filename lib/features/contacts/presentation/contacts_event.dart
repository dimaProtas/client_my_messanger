import 'package:equatable/equatable.dart';

abstract class ContactsEvent extends Equatable {
  const ContactsEvent();

  @override
  List<Object?> get props => [];
}

class FetchContacts extends ContactsEvent {}

class AddContact extends ContactsEvent {
  final String contactUserId;
  const AddContact(this.contactUserId);

  @override
  List<Object?> get props => [contactUserId];
}

class DeleteContact extends ContactsEvent {
  final String contactId;
  const DeleteContact(this.contactId);

  @override
  List<Object?> get props => [contactId];
}

class SearchUsers extends ContactsEvent {
  final String phone;
  const SearchUsers(this.phone);

  @override
  List<Object?> get props => [phone];
}
