import 'package:my_travaly/features/presentation/view_model/user_view_model.dart';

abstract class AuthState {}

class AuthInit extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserViewModel? user;

  AuthSuccess({required this.user});
}

class AuthLoggedOut extends AuthState {}

class AuthError extends AuthState {
  final String errorMessage;

  AuthError({this.errorMessage = ""});
}
