import 'package:bloc/bloc.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_confirmCode_usecase.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_login_usecase.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_register_usecase.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRegisterUsecase authRegisterUsecase;
  final ConfirmCodeUsecase confirmCodeUsecase;
  final AuthLoginUsecase authLoginUsecase;

  AuthCubit({
    required this.authRegisterUsecase,
    required this.confirmCodeUsecase,
    required this.authLoginUsecase,
  }) : super(AuthInitialState());

  Future<void> register({
    required String userName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoadingState());
    try {
      final result = await authRegisterUsecase.call({
        "username": userName,
        "email": email,
        "password": password,
      });

      if (result.isRight) {
        emit(AuthSuccessState());
      } else {
        emit(AuthErrorState(errorText: 'Something went wrong !'));
      }
    } catch (e) {
      emit(AuthErrorState(errorText: 'Something went wrong !'));
    }
  }

  Future<void> login({
    required String userName,
    required String password,
  }) async {
    emit(AuthLoadingState());
    try {
      final result = await authLoginUsecase.call({
        "username": userName,
        "password": password,
      });

      if (result.isRight) {
        emit(AuthSuccessState());
      } else {
        emit(AuthErrorState(errorText: 'Something went wrong !'));
      }
    } catch (e) {
      emit(AuthErrorState(errorText: 'Something went wrong !'));
    }
  }
  Future<void> confirmCode({
    required String email,
    required String code,
  }) async {
    emit(AuthLoadingState());
    try {
      final result = await confirmCodeUsecase.call({
        "email": email,
        "code": code,
      });

      if (result.isRight) {
        emit(AuthSuccessState());
      } else {
        emit(AuthErrorState(errorText: 'Something went wrong !'));
      }
    } catch (e) {
      emit(AuthErrorState(errorText: 'Something went wrong !'));
    }
  }
}
