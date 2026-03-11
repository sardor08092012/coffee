import 'dart:async';
import 'dart:io';

import 'package:coffee/src/core/config/dio_config.dart';
import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';
import 'package:coffee/src/features/home/data/source/home_data_source.dart';
import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class HomeDataSourceImple extends HomeDataSource {
  @override
  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      final response = await DioConfig.client.get(
        '/products/',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${GetStorage().read('accessToken')}',
          },
        ),
      );
      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final List data = response.data;

        final products = data.map((e) => ProductModel.fromJson(e)).toList();

        return Right(products);
      } else {
        throw DioException(requestOptions: response.requestOptions);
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

  @override
  Future<Either<Failure, ProductModel>> createProduct({
    required String name,
    required String description,
    required double price,
    List<File> images = const [],
  }) async {
    try {
      final formData = FormData.fromMap({
        'name': name,
        'description': description,
        'price': price.toStringAsFixed(2),
        if (images.isNotEmpty)
          'images': images
              .map(
                (file) => MultipartFile.fromFileSync(
                  file.path,
                  filename: file.path.split(Platform.pathSeparator).last,
                ),
              )
              .toList(),
      });

      final response = await DioConfig.client.post(
        '/products/create/',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer ${GetStorage().read('accessToken')}',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        final data = response.data as Map<String, dynamic>;
        final product = ProductModel.fromJson(data);
        return Right(product);
      } else {
        throw DioException(requestOptions: response.requestOptions);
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
