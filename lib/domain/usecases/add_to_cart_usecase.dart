import 'package:app/data/models/cart_model.dart';
import 'package:app/domain/repository/cart_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class AddToCartUseCase {
  final CartRepository repository;

  AddToCartUseCase({required this.repository});

  Future<bool> call(CartModel cartItem) async {
    return await repository.addProductToCart(cartItem);
  }
}
