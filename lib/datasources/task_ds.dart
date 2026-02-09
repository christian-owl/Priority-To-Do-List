import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/models/task.dart';
import 'package:todolist/repositories/task_repo.dart';

class Taskds extends TaskRepo {
  final Box<Task> box = Hive.box<Task>('task_box');

  @override
  Future<void> addTask(Task task) async {
    box.add(task);
  }

  @override
  Future<void> deleteTask(String id) async {
    box.delete(id);
  }

  @override
  Future<void> updateTask(Task task) async {
    box.put(task.id, task);
  }

  @override
  Future<List<Task>> getByCategory(String categoryId) async {
    final tasks = box.values
        .where((task) => task.categoryId == categoryId)
        .toList();
    tasks.sort((a, b) => b.priority.compareTo(a.priority));
    return tasks;
  }

  @override
  Future<List<Task>> getComplited(String categoryId) async {
    final tasks = box.values
        .where((task) => task.categoryId == categoryId)
        .toList();
    tasks.sort((a, b) => b.priority.compareTo(a.priority));
    return tasks;
  }

  @override
  Future<List<Task>> getUncomplited(String categoryId) async {
    final tasks = box.values
        .where((task) => task.categoryId == categoryId)
        .toList();
    tasks.sort((a, b) => b.priority.compareTo(a.priority));
    return tasks;
  }
}
