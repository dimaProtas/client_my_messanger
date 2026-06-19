import 'package:dartz/dartz.dart';
import 'package:client_my_messanger/core/errors/failures.dart';
import '../domain/profile_repository.dart';
import '../domain/profile_entity.dart';
import 'profile_remote_data_source.dart';
import 'profile_models.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, ProfileEntity>> getMyProfile() async {
    try {
      final model = await remoteDataSource.getMe();
      return Right(_mapToEntity(model));
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProfileEntity>> updateProfile(String username) async {
    try {
      final model = await remoteDataSource.updateMe(username);
      return Right(_mapToEntity(model));
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ProfileEntity _mapToEntity(ProfileModel model) {
    return ProfileEntity(
      id: model.id,
      phoneNumber: model.phone_number,
      username: model.username,
      createdAt: DateTime.parse(model.created_at),
      updatedAt: DateTime.parse(model.updated_at),
    );
  }
}
