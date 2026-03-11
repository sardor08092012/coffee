

import 'dart:io';

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';
import 'package:coffee/src/features/home/data/source/home_data_source.dart';
import 'package:coffee/src/features/home/domain/repository/home_repository.dart';

class HomeRepoImpl extends HomeRepository {
  HomeDataSource homeDataSource;
  HomeRepoImpl({
    required this.homeDataSource,
  });

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts() async {
    try {
      final result = await homeDataSource.getProducts();

      if (result.isRight) {
        return Right(result.right);
      } else {
        throw Exception();
      }
    } catch (e) {
      return Left(Failure(message: e.toString()));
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
      final result = await homeDataSource.createProduct(
        name: name,
        description: description,
        price: price,
        images: images,
      );

      if (result.isRight) {
        return Right(result.right);
      } else {
        throw Exception();
      }
    } catch (e) {
      return Left(Failure(message: e.toString()));
    }
  }
}
