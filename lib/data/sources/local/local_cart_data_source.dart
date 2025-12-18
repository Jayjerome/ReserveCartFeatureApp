import 'dart:convert';

import 'package:app/data/models/cart_model.dart';
import 'package:app/data/sources/cart_data_source.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartDataSource)
class LocalCartDataSource implements CartDataSource {
  final FlutterSecureStorage secureStorage;
  static const _key = 'cart_items';

  LocalCartDataSource(this.secureStorage);

  @override
  Future<bool> add(CartModel item) async {
    final items = await getAll();
    items.add(item);
    return _save(items);
  }

  @override
  Future<bool> delete(String id) async {
    final items = await getAll();
    items.removeWhere((e) => e.id == id);
    return _save(items);
  }

  @override
  Future<List<CartModel>> getAll() async {
    final data = await secureStorage.read(key: _key);
    if (data == null || data.isEmpty) return [];
    final list = jsonDecode(data) as List<dynamic>;
    return list.map((e) => CartModel.fromJson(e)).toList();
  }

  Future<bool> _save(List<CartModel> items) async {
    final jsonString = jsonEncode(items.map((e) => e.toJson()).toList());
    await secureStorage.write(key: _key, value: jsonString);
    return true;
  }
}