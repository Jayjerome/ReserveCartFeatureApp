import 'package:app/domain/repository/cart_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DeleteFromCartUseCase {
  final CartRepository repository;

  DeleteFromCartUseCase({required this.repository});

  Future<bool> call(int productId) async {
    return await repository.deleteProductFromCart(productId);
  }
}
