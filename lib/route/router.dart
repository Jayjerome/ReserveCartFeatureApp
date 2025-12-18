import 'package:app/presentation/cart_screen.dart';
import 'package:app/presentation/products_screen.dart';
import 'package:app/presentation/splash_screen.dart';
import 'package:app/route/route_constants.dart';
import 'package:app/utils/app_colors.dart';
import 'package:flutter/material.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case splashRoute:
      return MaterialPageRoute(
        builder: (context) => const SplashScreen(),
      );
    case cartScreen:
      return MaterialPageRoute(
        builder: (context) => const CartScreen(),
      );
    case productsScreen:
      return MaterialPageRoute(
        builder: (context) => ProductsScreen(),
      );
    default:
      return MaterialPageRoute(
        builder: (context) => const Scaffold(
          backgroundColor: AppColors.primaryColor,
          body: Center(child: Text('Ooops something went wrong....'),),
        ),
      );
  }
}
