import 'package:hive_flutter/hive_flutter.dart';

part 'category.g.dart';

@HiveType(typeId: 0)
class Category {

  @HiveField(0)
  final String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  int priority;
  @HiveField(3)
  bool isCompleted;
  @HiveField(4)
  String description;

  Category({
    required this.id,
    required this.name,
    required this.priority,
    this.isCompleted = false,
    required this.description
  });
}