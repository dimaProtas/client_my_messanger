import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import '../domain/auth_repository.dart';
import '../domain/user_entity.dart';
import 'auth_remote_data_source.dart';
import 'auth_models.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final FlutterSecureStorage storage;

  AuthRepositoryImpl(this.remoteDataSource, this.storage);

  @override
  Future<Either<Failure, UserEntity>> login(String phone, String password) async {
    try {
      final model = await remoteDataSource.login(phone, password);
      
      await storage.write(key: 'access_token', value: model.accessToken);
      await storage.write(key: 'refresh_token', value: model.refreshToken);
      
      return Right(_mapToEntity(model.user));
    } on Exception catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register(String phone, String password, String username) async {
    try {
      final model = await remoteDataSource.register(phone, password, username);
      
      await storage.write(key: 'access_token', value: model.accessToken);
      await storage.write(key: 'refresh_token', value: model.refreshToken);
      
      return Right(_mapToEntity(model.user));
    } on Exception catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      final refreshToken = await storage.read(key: 'refresh_token');
      if (refreshToken != null) {
        await remoteDataSource.logout(refreshToken);
      }
      await storage.deleteAll();
      return const Right(null);
    } on Exception catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> refreshTokens() async {
    try {
      final refreshToken = await storage.read(key: 'refresh_token');
      if (refreshToken == null) return const Left(AuthFailure('No refresh token found'));
      
      final model = await remoteDataSource.refresh(refreshToken);
      await storage.write(key: 'access_token', value: model.accessToken);
      await storage.write(key: 'refresh_token', value: model.refreshToken);
      
      return const Right(null);
    } on Exception catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  UserEntity _mapToEntity(UserModel model) {
    return UserEntity(
      id: model.id,
      phoneNumber: model.phoneNumber,
      username: model.username,
      createdAt: DateTime.parse(model.createdAt),
    );
  }
}
