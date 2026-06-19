import 'package:flutter_bloc/flutter_bloc.dart';
import '../domain/contacts_repository.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactsRepository _repository;

  ContactsBloc(this._repository) : super(ContactsInitial()) {
    on<FetchContacts>(_onFetchContacts);
    on<AddContact>(_onAddContact);
    on<DeleteContact>(_onDeleteContact);
    on<SearchUsers>(_onSearchUsers);
  }

  Future<void> _onFetchContacts(FetchContacts event, Emitter<ContactsState> emit) async {
    emit(ContactsLoading());
    final result = await _repository.getContacts();
    result.fold(
      (failure) => emit(const ContactsError('Failed to fetch contacts')),
      (contacts) => emit(ContactsLoaded(contacts)),
    );
  }

  Future<void> _onAddContact(AddContact event, Emitter<ContactsState> emit) async {
    final result = await _repository.addContact(event.contactUserId);
    result.fold(
      (failure) => emit(const ContactsError('Failed to add contact')),
      (_) => add(FetchContacts()),
    );
  }

  Future<void> _onDeleteContact(DeleteContact event, Emitter<ContactsState> emit) async {
    final result = await _repository.deleteContact(event.contactId);
    result.fold(
      (failure) => emit(const ContactsError('Failed to delete contact')),
      (_) => add(FetchContacts()),
    );
  }

  Future<void> _onSearchUsers(SearchUsers event, Emitter<ContactsState> emit) async {
    if (event.phone.isEmpty) {
      add(FetchContacts());
      return;
    }
    emit(ContactsSearchLoading());
    final result = await _repository.searchUsers(event.phone);
    result.fold(
      (failure) => emit(const ContactsError('Search failed')),
      (results) => emit(ContactsSearchResultsLoaded(results)),
    );
  }
}
