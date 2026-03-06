

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';

abstract class AuthRepository {
  Future<Either<Failure, void>> register({
    required Map<String, dynamic> userInfo,
  });
  Future<Either<Failure, void>> login({required Map<String, dynamic> userInfo});
   Future<Either<Failure, void>> confirm({required Map<String, dynamic> userInfo});
}
