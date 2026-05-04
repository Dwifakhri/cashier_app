import 'package:hive/hive.dart';

part 'product.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String? imagePath;

  @HiveField(3)
  final double buyPrice;

  @HiveField(4)
  final double sellPrice;

  @HiveField(5)
  final int stock;

  @HiveField(6)
  final DateTime createdAt;

  @HiveField(7)
  int? categoryId;

  Product({
    this.id,
    required this.name,
    this.imagePath,
    required this.buyPrice,
    required this.sellPrice,
    required this.stock,
    required this.createdAt,
    this.categoryId,
  });
}