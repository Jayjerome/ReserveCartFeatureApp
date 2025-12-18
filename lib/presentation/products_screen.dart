import 'dart:math';

import 'package:app/data/models/cart_model.dart';
import 'package:app/data/models/product_model.dart';
import 'package:app/presentation/controller/cart_controller.dart';
import 'package:app/route/route_constants.dart' as Routes;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../core/services/service_locator/injection.dart';

class ProductsScreen extends StatefulWidget {
  ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final CartController cartController = getIt<CartController>();
  final RxList<Product> products = <Product>[].obs;
  final Random random = Random();

  void _generateInitialProducts() {
    for (int i = 0; i < 10; i++) {
      products.add(Product(
        id: i.toString(),
        name: 'Product $i',
      ));
    }
  }

  @override
  void initState() {
    cartController.loadCart();
    cartController.startTicker();
    _generateInitialProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Get.toNamed(Routes.cartScreen);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
              itemCount: products.length,
              itemBuilder: (_, index) {
                final product = products[index];

                return ListTile(
                  title: Text(product.name),
                  trailing: ElevatedButton(
                    onPressed: () {
                      cartController.addProduct(
                        CartModel(id: product.id, name: product.name),
                        reservationMinutes: 1,
                      );
                    },
                    child: Text('Add to Cart'),
                  ),
                );
              },
            )),
          )

        ],
      ),
    );
  }
}

