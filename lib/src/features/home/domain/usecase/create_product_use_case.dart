import 'dart:io';

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/usecase/usecase.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';
import 'package:coffee/src/features/home/domain/repository/home_repository.dart';
import 'package:equatable/equatable.dart';

class CreateProductUseCase extends UseCase<ProductModel, CreateProductParams> {
  final HomeRepository homeRepository;

  CreateProductUseCase({
    required this.homeRepository,
  });

  @override
  Future<Either<Failure, ProductModel>> call(CreateProductParams params) {
    return homeRepository.createProduct(
      name: params.name,
      description: params.description,
      price: params.price,
      images: params.images,
    );
  }
}

class CreateProductParams extends Equatable {
  final String name;
  final String description;
  final double price;
  final List<File> images;

  const CreateProductParams({
    required this.name,
    required this.description,
    required this.price,
    this.images = const [],
  });

  @override
  List<Object?> get props => [name, description, price, images];
}

