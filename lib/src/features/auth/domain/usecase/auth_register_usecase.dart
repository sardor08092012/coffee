

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/usecase/usecase.dart';
import 'package:coffee/src/features/auth/domain/repository/auth_repository.dart';
import 'package:coffee/src/core/utils/color_print.dart';

class AuthRegisterUsecase extends UseCase<void, Map<String, dynamic>> {
  final AuthRepository authRepository;

  AuthRegisterUsecase({required this.authRepository});

  @override
  Future<Either<Failure, void>> call(Map<String, dynamic> params) {
    printColor('USECASE REGISTER called with: $params', 'yellow');
    return authRepository.register(userInfo: params);
  }
}
