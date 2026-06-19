import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import 'profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> getMyProfile();
  Future<Either<Failure, ProfileEntity>> updateProfile(String username);
}
