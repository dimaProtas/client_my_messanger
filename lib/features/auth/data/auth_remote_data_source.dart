import 'package:dio/dio.dart';
import 'auth_models.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login(String phone, String password);
  Future<AuthResponseModel> register(String phone, String password, String username);
  Future<void> logout(String refreshToken);
  Future<AuthResponseModel> refresh(String refreshToken);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceImpl(this.dio);

  @override
  Future<AuthResponseModel> login(String phone, String password) async {
    final response = await dio.post('/auth/login', data: {
      'phone_number': phone,
      'password': password,
    });
    return AuthResponseModel.fromJson(response.data);
  }

  @override
  Future<AuthResponseModel> register(String phone, String password, String username) async {
    final response = await dio.post('/auth/register', data: {
      'phone_number': phone,
      'password': password,
      'username': username,
    });
    return AuthResponseModel.fromJson(response.data);
  }

  @override
  Future<void> logout(String refreshToken) async {
    await dio.post('/auth/logout', data: {
      'refresh_token': refreshToken,
    });
  }

  @override
  Future<AuthResponseModel> refresh(String refreshToken) async {
    final response = await dio.post('/auth/refresh', data: {
      'refresh_token': refreshToken,
    });
    return AuthResponseModel.fromJson(response.data);
  }
}
