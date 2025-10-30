import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_travaly/core/usecases/usecase.dart';
import 'package:my_travaly/features/domain/entity/UserEntity.dart';
import 'package:my_travaly/features/domain/usecases/auth_usecase.dart';
import 'package:my_travaly/features/presentation/view_model/user_view_model.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthSignInUseCase authSignInUseCase;
  AuthSignOutUseCase authSignOutUseCase;
  GetAuthUserUseCase getAuthUserUseCase;

  AuthCubit(this.authSignInUseCase, this.authSignOutUseCase, this.getAuthUserUseCase) : super(AuthInit());

  Future<void> login() async {
    emit(AuthLoading());
    final result = await authSignInUseCase(NoParams());
    result.fold((failure) => emit(AuthError()), (user) => emit(AuthSuccess(user: _mapEntityToViewModel(user))));
  }

  Future<void> getAuthUser() async {
    emit(AuthLoading());
    final result = await getAuthUserUseCase(NoParams());
    result.fold((failure) => emit(AuthError()), (user) => emit(AuthSuccess(user: _mapEntityToViewModel(user))));
  }

  Future<void> logout() async {
    emit(AuthLoading());
    final result = await authSignOutUseCase(NoParams());
    result.fold((failure) => emit(AuthError(errorMessage: failure.toString())), (r) => emit(AuthLoggedOut()));
  }

  UserViewModel? _mapEntityToViewModel(UserEntity? entity) {
    if(entity == null) return null;
    return UserViewModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      photoUrl: entity.photoUrl,
    );
  }
}
