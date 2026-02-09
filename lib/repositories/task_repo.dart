import 'package:todolist/models/task.dart';

abstract class TaskRepo {
  Future<List<Task>> getUncomplited(String categoryId);
  Future<List<Task>> getComplited(String categoryId);
  Future<List<Task>> getByCategory(String categoryId);
  Future<void> addTask(Task task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(String id);
}
