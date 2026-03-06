
import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/usecase/usecase.dart';
import 'package:coffee/src/features/auth/data/repository/auth_repo_impl.dart';
import 'package:coffee/src/core/utils/color_print.dart';

class ConfirmCodeUsecase extends UseCase<void, Map<String, dynamic>> {
  final AuthRepoImpl confrimCodeRepository;

  ConfirmCodeUsecase({required this.confrimCodeRepository});

  @override
  Future<Either<Failure, void>> call(Map<String, dynamic> params) {
    printColor('USECASE CONFIRM-CODE called with: $params', 'yellow');
    return confrimCodeRepository.confirm(userInfo: params);
  }
}