part of "auth_cubit.dart";

abstract class AuthState {}

class AuthInitialState extends AuthState {}

class AuthErrorState extends AuthState {
  final String errorText;
  AuthErrorState({required this.errorText});
}

class AuthSuccessState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthConfirmSuccessState extends AuthState {}
