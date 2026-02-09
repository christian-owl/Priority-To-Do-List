import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/datasources/task_ds.dart';
import 'package:todolist/repositories/category_repo.dart';  
import 'package:todolist/models/category.dart';

class Categoryds extends CategoryRepo {
  final Box<Category> box = Hive.box<Category>('category_box');

  @override
  Future<void> addCategory(Category category) async {
    box.add(category);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await box.delete(id);
    final tasks = await Taskds().getByCategory(id);
    for (var task in tasks) {
      await Taskds().deleteTask(task.id);
    }
  }

  @override
  Future<void> updateCategory(Category category) async {
    box.put(category.id, category);
  }

  @override
  Future<List<Category>> getCompleted() async{
    return Future.value(
      box.values.where((category) => category.isCompleted).toList(),
    );
  }

  @override
  Future<List<Category>> getUncompleted() async {
    return Future.value(
      box.values.where((category) => !category.isCompleted).toList(),
    );
  }
  
}