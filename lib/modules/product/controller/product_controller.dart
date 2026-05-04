import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../../models/product.dart';

class ProductController extends ChangeNotifier {
  final Box<Product> box = Hive.box<Product>('products');

  String _search = '';

  List<Product> get products {
    final all = box.values.toList();

    if (_search.isEmpty) return all;

    return all
        .where((p) => p.name.toLowerCase().contains(_search))
        .toList();
  }

  void setSearch(String value) {
    _search = value.toLowerCase();
    notifyListeners();
  }

  void add(Product product) {
    box.add(product);
    notifyListeners();
  }

  void update(int index, Product product) {
    box.putAt(index, product);
    notifyListeners();
  }

  void delete(int index) {
    box.deleteAt(index);
    notifyListeners();
  }
}