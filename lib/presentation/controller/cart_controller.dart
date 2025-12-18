import 'dart:async';

import 'package:app/data/models/cart_model.dart';
import 'package:app/domain/usecases/add_to_cart_usecase.dart';
import 'package:app/domain/usecases/delete_from_cart_usecase.dart';
import 'package:app/domain/usecases/get_cart_usecase.dart';
import 'package:get/get.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class CartController extends GetxController {
  final GetCartUseCase getCartUseCase;
  final AddToCartUseCase addToCartUseCase;
  final DeleteFromCartUseCase deleteFromCartUseCase;

  CartController({
    required this.getCartUseCase,
    required this.deleteFromCartUseCase,
    required this.addToCartUseCase,
  });

  var cartProducts = <CartModel>[].obs;
  final remainingTimes = <String, RxInt>{}.obs;
  Timer? _ticker;

  @override
  void onClose() {
    _ticker?.cancel();
    super.onClose();
  }

  Future<void> loadCart() async {
    final items = await getCartUseCase.call();
    cartProducts.assignAll(items);

    final now = DateTime.now();

    for (var item in items) {
      if (item.reservedUntil != null) {
        final diff = item.reservedUntil!.difference(now).inSeconds;
        remainingTimes[item.id] ??= (diff > 0 ? diff : 0).obs;
      } else {
        remainingTimes[item.id] = 0.obs;
      }
    }
  }

  void addProduct(CartModel item, {int reservationMinutes = 2}) {
    final reservedUntil = DateTime.now().add(Duration(minutes: reservationMinutes));
    final newItem = CartModel(
      id: item.id,
      name: item.name,
      reservedUntil: reservedUntil,
    );
    cartProducts.add(newItem);
    addToCartUseCase.call(newItem);
    remainingTimes[newItem.id] = (reservationMinutes * 60).obs;
  }

  void removeProduct(String productId) {
    cartProducts.removeWhere((item) => item.id == productId);
    deleteFromCartUseCase.call(int.parse(productId));
  }

  void startTicker() {
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      final expired = <String>[];

      for (var item in cartProducts) {
        final rxSeconds = remainingTimes[item.id];
        if (rxSeconds == null || item.reservedUntil == null) continue;

        final diff = item.reservedUntil!.difference(now).inSeconds;
        if (diff <= 0) {
          expired.add(item.id);
        } else {
          rxSeconds.value = diff; // reactive update
        }
      }

      for (var id in expired) {
        removeProduct(id);
      }
    });
  }

  RxInt? remainingTime(String productId) => remainingTimes[productId];
}
