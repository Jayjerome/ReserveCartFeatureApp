import 'package:app/data/models/cart_model.dart';
import 'package:app/data/sources/cart_data_source.dart';
import 'package:app/domain/repository/cart_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImplementation extends CartRepository {
  final CartDataSource dataSource;

  CartRepositoryImplementation(this.dataSource);

  @override
  Future<bool> addProductToCart(CartModel item) {
    return dataSource.add(item);
  }

  @override
  Future<bool> deleteProductFromCart(int productId) {
    return dataSource.delete(productId.toString());
  }

  @override
  Future<List<CartModel>> getCart() {
    return dataSource.getAll();
  }
}

