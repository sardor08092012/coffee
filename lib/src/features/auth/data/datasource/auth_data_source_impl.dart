import 'dart:async';
import 'dart:io';

import 'package:coffee/src/core/config/dio_config.dart';
import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/utils/color_print.dart';
import 'package:coffee/src/features/auth/data/datasource/auth_data_source.dart';
import 'package:get_storage/get_storage.dart';
import 'package:dio/dio.dart';

class AuthDataSourceImpl extends AuthDataSource {
  @override
  Future<Either<Failure, void>> register({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('REGISTER request body: $userInfo', 'yellow');
      final res = await DioConfig.client.post(
        '/register/',
        data: userInfo,
      );

      if (res.statusCode != null &&
          res.statusCode! >= 200 &&
          res.statusCode! < 300) {
        printColor('REGISTER success: ${res.data}', 'green');
        // ignore: void_checks
        return Right('success');
      } else {
        printColor(
          'REGISTER failed with status ${res.statusCode}: ${res.data}',
          'red',
        );
        throw Exception();
      }
    } on TimeoutException catch (e) {
      printColor('REGISTER TimeoutException: $e', 'red');
      throw TimeoutException(e.message);
    } on SocketException catch (e) {
      printColor('REGISTER SocketException: $e', 'red');
      throw SocketException(e.message);
    } on DioException catch (e) {
      printColor(
        'REGISTER DioException: ${e.message} | data: ${e.response?.data}',
        'red',
      );
      throw DioException(requestOptions: e.requestOptions);
    } catch (e) {
      printColor('REGISTER unknown exception: $e', 'red');
      throw Exception();
    }
  }

  @override
  Future<Either<Failure, void>> login({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('LOGIN request body: $userInfo', 'yellow');
      final res = await Dio().post(
        'https://api-service.fintechhub.uz/login/',
        data: userInfo,
      );

      if (res.statusCode != null &&
          res.statusCode! >= 200 &&
          res.statusCode! < 300) {
        printColor('LOGIN success: ${res.data}', 'green');
        GetStorage().write("refreshToken", res.data['tokens']['refresh']);
        GetStorage().write("accessToken", res.data['tokens']['access']);
        // ignore: void_checks
        return Right('success');
      } else {
        printColor(
          'LOGIN failed with status ${res.statusCode}: ${res.data}',
          'red',
        );
        throw Exception();
      }
    } on TimeoutException catch (e) {
      printColor('LOGIN TimeoutException: $e', 'red');
      throw TimeoutException(e.message);
    } on SocketException catch (e) {
      printColor('LOGIN SocketException: $e', 'red');
      throw SocketException(e.message);
    } on DioException catch (e) {
      printColor(
        'LOGIN DioException: ${e.message} | data: ${e.response?.data}',
        'red',
      );
      throw DioException(requestOptions: e.requestOptions);
    } catch (e) {
      printColor('LOGIN unknown exception: $e', 'red');
      throw Exception();
    }
  }

  @override
  Future<Either<Failure, void>> confirmPassWord({
    required Map<String, dynamic> userInfo,
  }) async {
    try {
      printColor('Verify otp info code $userInfo', 'yellow');
      final res = await Dio().post(
        'https://api-service.fintechhub.uz/otp-verify/',
        data: userInfo,
      );

      if (res.statusCode != null &&
          res.statusCode! >= 200 &&
          res.statusCode! < 300) {
        printColor(
          'Verify otp has been finished succesfully ${res.data}',
          'green',
        );
        GetStorage().write("refreshToken", res.data['tokens']['refresh']);
        GetStorage().write("accessToken", res.data['tokens']['access']);
        // ignore: void_checks
        return Right('success');
      } else {
        printColor('Registration failed: ${res.data}', 'red');
        throw Exception();
      }
    } on TimeoutException catch (e) {
      throw TimeoutException(e.message);
    } on SocketException catch (e) {
      throw SocketException(e.message);
    } on DioException catch (e) {
      throw DioException(requestOptions: e.requestOptions);
    } catch (e) {
      throw Exception();
    }
  }
}
