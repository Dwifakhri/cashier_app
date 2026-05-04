import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 1) // ⚠️ beda dari Product (0)
class Category extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  DateTime createdAt;

  Category({
    required this.name,
    required this.createdAt,
  });
}