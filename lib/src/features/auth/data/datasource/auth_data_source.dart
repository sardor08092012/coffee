import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';

abstract class AuthDataSource {
  Future<Either<Failure, void>> register({
    required Map<String, dynamic> userInfo,
  });
  Future<Either<Failure, void>> login({required Map<String, dynamic> userInfo});
  Future<Either<Failure, void>> confirmPassWord({
    required Map<String, dynamic> userInfo,
  });
}
