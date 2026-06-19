import 'package:dio/dio.dart';
import 'profile_models.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> getMe();
  Future<ProfileModel> updateMe(String username);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final Dio dio;

  ProfileRemoteDataSourceImpl(this.dio);

  @override
  Future<ProfileModel> getMe() async {
    final response = await dio.get('/users/me');
    return ProfileModel.fromJson(response.data);
  }

  @override
  Future<ProfileModel> updateMe(String username) async {
    final response = await dio.put('/users/me', data: {'username': username});
    return ProfileModel.fromJson(response.data);
  }
}
