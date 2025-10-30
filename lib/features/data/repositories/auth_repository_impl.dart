import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:my_travaly/core/error/failure.dart';
import 'package:my_travaly/features/data/datasource/local/local_storage_service.dart';
import 'package:my_travaly/features/data/datasource/mapper/UserModelMapper.dart';
import 'package:my_travaly/features/data/datasource/remote/auth_data_source.dart';
import 'package:my_travaly/features/data/model/user_model.dart';
import 'package:my_travaly/features/domain/entity/UserEntity.dart';
import 'package:my_travaly/features/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthGoogleDataSource dataSource;
  LocalStorageService localStorageService;
  AuthRepositoryImpl({required this.dataSource, required this.localStorageService});

  @override
  Future<Either<Failure, UserEntity>> signIn() async {
    try {
      GoogleSignInAccount? user = await dataSource.signIn();
      if (user != null) {
        final userModel=UserModel(
          id:user.id,
          displayName: user.displayName,
          email: user.email,
          photoUrl: user.photoUrl,
        );
        localStorageService.saveUser(userModel.toJson());
        localStorageService.setLoggedIn(true);
        final userEntity = UserModelMapper.fromModel(userModel);
        return right(userEntity);
      } else {
        throw AuthFailure("Authorization not granted.");
      }
    } catch (e) {
      debugPrint("Error during Google Sign-In: $e");
      throw AuthFailure("Error during Google Sign-In: $e");
    }
  }

  @override
  Future<Either<Failure, bool>> signOut() async {
    try {
      final result = await dataSource.signOut();
      localStorageService.clearAll();
      return right(result);
    } catch (e) {
      throw AuthFailure("Error during Google Sign-Out: $e");
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getAuthUser() async{
      final user = localStorageService.getUser();
      if (user != null) {
        final userModel=UserModel.fromJson(user);
        final userEntity = UserModelMapper.fromModel(userModel);
        return right(userEntity);
      } else {
        return  left(AuthFailure("Authorization Failed"));
      }

  }
}
