import 'package:app/data/models/cart_model.dart';

abstract class CartDataSource {
  Future<bool> add(CartModel item);
  Future<bool> delete(String id);
  Future<List<CartModel>> getAll();
}
