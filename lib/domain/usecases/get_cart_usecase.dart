import 'package:app/data/models/cart_model.dart';
import 'package:app/domain/repository/cart_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GetCartUseCase {
  final CartRepository repository;

  GetCartUseCase({required this.repository});

  Future<List<CartModel>> call() async {
    return await repository.getCart();
  }
}