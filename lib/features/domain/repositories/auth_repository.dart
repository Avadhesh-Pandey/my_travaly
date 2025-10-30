import 'package:dartz/dartz.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/features/domain/entity/UserEntity.dart';


abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> signIn();
  Future<Either<Failure, UserEntity>> getAuthUser();
  Future<Either<Failure, bool>> signOut();
}
