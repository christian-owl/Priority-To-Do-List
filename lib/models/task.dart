import 'package:hive_flutter/hive_flutter.dart';

part 'task.g.dart';

@HiveType(typeId: 1)
class Task {
  @HiveField(0)
  final String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  int priority;
  @HiveField(3)
  bool isCompleted;
  @HiveField(4)
  String categoryId;

  Task({
    required this.id,
    required this.name,
    required this.priority,
    required this.categoryId,
    this.isCompleted = false,
  });
}