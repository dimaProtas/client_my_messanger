import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import 'contact_entity.dart';

abstract class ContactsRepository {
  Future<Either<Failure, List<ContactEntity>>> getContacts();
  Future<Either<Failure, void>> addContact(String contactUserId);
  Future<Either<Failure, void>> deleteContact(String contactId);
  Future<Either<Failure, List<ContactEntity>>> searchUsers(String phone);
}
