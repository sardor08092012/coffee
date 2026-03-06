
import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/utils/color_print.dart';
import 'package:coffee/src/features/auth/data/datasource/auth_data_source.dart';
import 'package:coffee/src/features/auth/domain/repository/auth_repository.dart';

class AuthRepoImpl extends AuthRepository {
  final AuthDataSource authDataSource;

  AuthRepoImpl({required this.authDataSource});

  @override
  Future<Either<Failure, void>> login({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('REPO LOGIN called with: $userInfo', 'yellow');
      final result = await authDataSource.login(userInfo: userInfo);
      if (result.isRight) {
        printColor('REPO LOGIN success (Right)', 'green');
        return Right('');
      } else {
        printColor('REPO LOGIN returned Left from datasource', 'red');
        throw Exception();
      }
    } catch (e) {
      printColor('REPO LOGIN exception: $e', 'red');
      return Left(Failure());
    }
  }

    @override
  Future<Either<Failure, void>> confirm({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('REPO CONFIRM called with: $userInfo', 'yellow');
      final result = await authDataSource.confirmPassWord(userInfo: userInfo);

      if (result.isRight) {
        printColor('REPO CONFIRM success (Right)', 'green');
        return Right('');
      } else {
        printColor('REPO CONFIRM returned Left from datasource', 'red');
        throw Exception("Datasource returned Left");
      }
    } catch (e) {
      printColor('REPO CONFIRM exception: $e', 'red');
      return Left(Failure());
    }
  }

  @override
  Future<Either<Failure, void>> register({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('REPO REGISTER called with: $userInfo', 'yellow');
      final result = await authDataSource.register(userInfo: userInfo);
      if (result.isRight) {
        printColor('REPO REGISTER success (Right)', 'green');
        return Right('');
      } else {
        printColor('REPO REGISTER returned Left from datasource', 'red');
        throw Exception();
      }
    } catch (e) {
      printColor('REPO REGISTER exception: $e', 'red');
      return Left(Failure());
    }
  }
}
