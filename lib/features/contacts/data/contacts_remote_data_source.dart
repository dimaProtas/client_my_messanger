import 'package:dio/dio.dart';
import 'contact_models.dart';

abstract class ContactsRemoteDataSource {
  Future<List<ContactModel>> getContacts();
  Future<void> addContact(String contactUserId);
  Future<void> deleteContact(String contactId);
  Future<List<UserSearchResultModel>> searchUsers(String phone);
}

class ContactsRemoteDataSourceImpl implements ContactsRemoteDataSource {
  final Dio dio;

  ContactsRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ContactModel>> getContacts() async {
    final response = await dio.get('/contacts');
    return (response.data as List).map((e) => ContactModel.fromJson(e)).toList();
  }

  @override
  Future<void> addContact(String contactUserId) async {
    await dio.post('/contacts', data: {'contact_user_id': contactUserId});
  }

  @override
  Future<void> deleteContact(String contactId) async {
    await dio.delete('/contacts/$contactId');
  }

  @override
  Future<List<UserSearchResultModel>> searchUsers(String phone) async {
    final response = await dio.get('/users/search', queryParameters: {'phone': phone});
    final List users = response.data as List;
    return users.map((e) => UserSearchResultModel.fromJson(e)).toList();
  }
}
