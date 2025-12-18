import 'package:app/core/services/service_locator/injection.dart';
import 'package:app/presentation/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final CartController cartController = getIt<CartController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text('Cart'),
        centerTitle: false,
      ),
      body: CustomScrollView(
        slivers: [
          Obx(() {
            if (cartController.cartProducts.isNotEmpty) {
              return SliverList(
                delegate: SliverChildBuilderDelegate((
                  BuildContext context,
                  int index,
                ) {
                  final item = cartController.cartProducts[index];
                  final secondsRx = cartController.remainingTime(item.id);

                  if (secondsRx == null) return const SizedBox();

                  return Obx(() => ListTile(
                    title: Text(item.name),
                    trailing: Text('Reserved until: ${secondsRx.value} secs'),
                  ));
                }, childCount: cartController.cartProducts.length),
              );
            } else {
              return SliverPadding(
                padding: const EdgeInsets.all(20),
                sliver: SliverToBoxAdapter(
                  child: Center(child: Text("Your cart is empty")),
                ),
              );
            }
          }),
        ],
      ),
    );
  }
}
