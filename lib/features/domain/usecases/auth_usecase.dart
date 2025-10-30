import 'package:dartz/dartz.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/core/usecases/usecase.dart';
import 'package:my_travaly/features/domain/entity/UserEntity.dart';
import 'package:my_travaly/features/domain/repositories/auth_repository.dart';

class AuthSignInUseCase implements UseCase<UserEntity?,NoParams> {
  final AuthRepository authRepository;
  AuthSignInUseCase(this.authRepository);

  @override
  Future<Either<Failure, UserEntity?>> call(NoParams params) {
    return authRepository.signIn();
  }
}

class AuthSignOutUseCase implements UseCase<bool,NoParams> {
  final AuthRepository authRepository;
  AuthSignOutUseCase(this.authRepository);

  @override
  Future<Either<Failure, bool>> call(NoParams params) {
    return authRepository.signOut();
  }
}

class GetAuthUserUseCase implements UseCase<UserEntity?,NoParams> {
  final AuthRepository authRepository;
  GetAuthUserUseCase(this.authRepository);

  @override
  Future<Either<Failure, UserEntity?>> call(NoParams params) {
    return authRepository.getAuthUser();
  }
}
