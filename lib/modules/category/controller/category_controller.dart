import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../../../models/category.dart';

class CategoryController extends ChangeNotifier {
  final box = Hive.box<Category>('categories');

  List<Category> get categories => box.values.toList();

  Category? getByKey(int key) => box.get(key);

  Map<int, Category> get categoriesMap => box.toMap().cast<int, Category>();

  int add(String name) {
    final key = box.add(Category(
      name: name,
      createdAt: DateTime.now(),
    )) as int;
    notifyListeners();
    return key;
  }

  void delete(int index) {
    box.deleteAt(index);
    notifyListeners();
  }
}