import 'package:app/data/models/cart_model.dart';

abstract class CartRepository {
  Future<bool> addProductToCart(
      CartModel cartItem);

  Future<bool> deleteProductFromCart(int productId);

  Future<List<CartModel>> getCart();
}
