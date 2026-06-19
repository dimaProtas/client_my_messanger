import 'package:equatable/equatable.dart';
import '../domain/contact_entity.dart';

abstract class ContactsState extends Equatable {
  const ContactsState();

  @override
  List<Object?> get props => [];
}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<ContactEntity> contacts;
  const ContactsLoaded(this.contacts);

  @override
  List<Object?> get props => [contacts];
}

class ContactsSearchLoading extends ContactsState {}

class ContactsSearchResultsLoaded extends ContactsState {
  final List<ContactEntity> results;
  const ContactsSearchResultsLoaded(this.results);

  @override
  List<Object?> get props => [results];
}

class ContactsError extends ContactsState {
  final String message;
  const ContactsError(this.message);

  @override
  List<Object?> get props => [message];
}
