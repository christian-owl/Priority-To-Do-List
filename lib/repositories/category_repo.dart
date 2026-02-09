import 'package:todolist/models/category.dart';

abstract class CategoryRepo {
  Future<List<Category>> getUncompleted();
  Future<List<Category>> getCompleted();
  Future<void> addCategory(Category category);
  Future<void> updateCategory(Category category);
  Future<void> deleteCategory(String id);
}