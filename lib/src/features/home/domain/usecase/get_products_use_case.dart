

import 'package:coffee/src/core/either/either.dart';
import 'package:coffee/src/core/faileur/failures.dart';
import 'package:coffee/src/core/usecase/usecase.dart';
import 'package:coffee/src/features/home/data/models/product_model.dart';
import 'package:coffee/src/features/home/domain/repository/home_repository.dart';

class GetProductsUseCase extends UseCase<List<ProductModel>, NoParams> {
  HomeRepository homeRepository;
  GetProductsUseCase({
    required this.homeRepository,
  });

  @override
  Future<Either<Failure, List<ProductModel>>> call(NoParams params) {
    return homeRepository.getProducts();
  }
}
