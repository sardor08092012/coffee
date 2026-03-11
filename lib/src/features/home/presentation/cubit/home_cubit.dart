part of 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetProductsUseCase getProductsUseCase;
  final CreateProductUseCase createProductUseCase;

  HomeCubit({
    required this.getProductsUseCase,
    required this.createProductUseCase,
  }) : super(HomeState()) {
    getProducts();
  }

  Future<void> getProducts() async {
    emit(HomeState(status: HomeStatus.loading));
    final result = await getProductsUseCase.call(NoParams());
    if (result.isRight) {
      emit(HomeState(status: HomeStatus.loaded, productModel: result.right));
    } else {
      emit(HomeState(status: HomeStatus.error, errorText: result.left.message));
    }
  }

  Future<Either<Failure, ProductModel>> createProduct({
    required String name,
    required String description,
    required double price,
    List<File> images = const [],
  }) async {
    emit(
      HomeState(
        status: HomeStatus.loading,
        productModel: state.productModel,
      ),
    );

    final params = CreateProductParams(
      name: name,
      description: description,
      price: price,
      images: images,
    );

    printColor(
      '[HOME] Creating product name=$name price=$price hasImage=${images.isNotEmpty}',
      'yellow',
    );

    final result = await createProductUseCase(params);

    if (result.isRight) {
      printColor(
        '[HOME] Product created with id=${result.right.id}',
        'green',
      );
      await getProducts();
    } else {
      emit(
        HomeState(
          status: HomeStatus.error,
          errorText: result.left.message,
          productModel: state.productModel,
        ),
      );
    }

    return result;
  }
}
