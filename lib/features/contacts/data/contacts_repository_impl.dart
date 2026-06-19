import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import '../domain/contacts_repository.dart';
import '../domain/contact_entity.dart';
import 'contacts_remote_data_source.dart';
import 'contact_models.dart';

class ContactsRepositoryImpl implements ContactsRepository {
  final ContactsRemoteDataSource remoteDataSource;

  ContactsRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<ContactEntity>>> getContacts() async {
    try {
      final models = await remoteDataSource.getContacts();
      return Right(models.map((m) => _mapToEntity(m)).toList());
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addContact(String contactUserId) async {
    try {
      await remoteDataSource.addContact(contactUserId);
      return const Right(null);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteContact(String contactId) async {
    try {
      await remoteDataSource.deleteContact(contactId);
      return const Right(null);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ContactEntity>>> searchUsers(String phone) async {
    try {
      final results = await remoteDataSource.searchUsers(phone);
      // This is a bit tricky because search returns UserSearchResultModel, not ContactModel.
      // We map them to ContactEntity for consistency in the UI, although they aren't "contacts" yet.
      return Right(results.map((u) => ContactEntity(
        id: '', // ID is not yet a contact ID
        userId: 'me', // Current user
        contactUserId: u.id,
        username: u.username,
        phoneNumberMasked: u.phone_number,
        createdAt: DateTime.now(),
      )).toList());
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ContactEntity _mapToEntity(ContactModel model) {
    return ContactEntity(
      id: model.id,
      userId: model.user_id,
      contactUserId: model.contactUser.id,
      username: model.contactUser.username,
      phoneNumberMasked: model.contactUser.phone_number,
      createdAt: DateTime.parse(model.created_at),
    );
  }
}
