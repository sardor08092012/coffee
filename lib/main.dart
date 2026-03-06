import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/features/auth/data/datasource/auth_data_source_impl.dart';
import 'package:coffee/src/features/auth/data/repository/auth_repo_impl.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_confirmCode_usecase.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_login_usecase.dart';
import 'package:coffee/src/features/auth/domain/usecase/auth_register_usecase.dart';
import 'package:coffee/src/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:coffee/src/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:coffee/src/features/splash/screens/loading_screen.dart';
import 'package:coffee/src/features/splash/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  final authRepository = AuthRepoImpl(
    authDataSource: AuthDataSourceImpl(),
  );
  print('user current token access ${GetStorage().read('accessToken')}');

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(
            authRegisterUsecase: AuthRegisterUsecase(
              authRepository: authRepository,
            ),
            confirmCodeUsecase: ConfirmCodeUsecase(
              confrimCodeRepository: authRepository,
            ),
            authLoginUsecase: AuthLoginUsecase(
              authRepository: authRepository,
            ),
          ),
        ),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Coffee',
      theme: ThemeData(
        colorScheme: ColorScheme.light(primary: AppColors.primary),
      ),
      home: GetStorage().read('refreshToken') != null
          ? LoadingScreen()
          : SignInScreen(),
    );
  }
}
