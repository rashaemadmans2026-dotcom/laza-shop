import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/product_service.dart';
import '../../services/cache_helper.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductService service = ProductService();

  ProductCubit() : super(ProductInitial());
  Future<void> getProducts() async {
    emit(ProductLoading());
    try {
      final products = await service.fetchProducts();
      await CacheHelper.cacheProducts(products);
      emit(ProductLoaded(products));
    } catch (e) {
      // هذا السطر سيجعل الشاشة تعرض نوع الخطأ (سواء كان 404 أو مشكلة إنترنت)
      emit(ProductError("Real Error: ${e.toString()}"));
    }

  }
  // Future<void> getProducts() async {
  //   emit(ProductLoading());
  //   try {
  //     final products = await service.fetchProducts();
  //     await CacheHelper.cacheProducts(products);
  //     emit(ProductLoaded(products));
  //   } catch (e) {
  //     final cached = CacheHelper.getCachedProducts();
  //     if (cached.isNotEmpty) {
  //       emit(ProductLoaded(cached));
  //     } else {
  //       emit(ProductError(e.toString()));
  //     }
  //   }
  // }
}