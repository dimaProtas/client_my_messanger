import 'package:dartz/dartz.dart';
import 'user_entity.dart';
import 'package:client_my_messanger/core/errors/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login(String phone, String password);
  Future<Either<Failure, UserEntity>> register(String phone, String password, String username);
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, void>> refreshTokens();
}
