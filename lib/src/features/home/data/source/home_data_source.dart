

import 'dart:io';

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';

abstract class HomeDataSource {
  Future<Either<Failure, List<ProductModel>>> getProducts();

  Future<Either<Failure, ProductModel>> createProduct({
    required String name,
    required String description,
    required double price,
    List<File> images = const [],
  });
}
