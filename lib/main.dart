import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/models/category.dart';
import 'package:todolist/models/task.dart';
import 'package:todolist/view/category_page.dart';
import 'package:todolist/view/home_page.dart';

void main() async{
  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(CategoryAdapter());
  Hive.registerAdapter(TaskAdapter()); 
  await Hive.openBox<Category>('category_box');
  await Hive.openBox<Task>('task_box');
  
  runApp(const ToDoList());
}

class ToDoList extends StatelessWidget {
  const ToDoList({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/category': (context) => CategoryPage(),
      },
      title: 'ToDoList',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.cyanAccent),
        brightness: Brightness.light
      ),
      home: const ToDoListHomePage(title: 'Organizza le tue attività'),
    );
  }
}