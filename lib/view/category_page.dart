import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/datasources/task_ds.dart';
import 'package:todolist/models/category.dart';
import 'package:todolist/models/task.dart';
import 'package:todolist/view/widgets/task_card.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});
  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

enum TaskFilter { all, completed, pending }

class _CategoryPageState extends State<CategoryPage> {
  TaskFilter _selectedFilter = TaskFilter.all;
  var box = Hive.box<Task>('task_box');
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final category = ModalRoute.of(context)!.settings.arguments as Category;
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SegmentedButton<TaskFilter>(
            segments: const <ButtonSegment<TaskFilter>>[
              ButtonSegment<TaskFilter>(
                value: TaskFilter.all,
                label: Text('Tutti'),
              ),
              ButtonSegment<TaskFilter>(
                value: TaskFilter.completed,
                label: Text('Completati'),
              ),
              ButtonSegment<TaskFilter>(
                value: TaskFilter.pending,
                label: Text('In sospeso'),
              ),
            ],
            selected: <TaskFilter>{_selectedFilter},
            onSelectionChanged: (Set<TaskFilter> newSelection) {
              setState(() {
                _selectedFilter = newSelection.first;
              });
            },
          ),
          ValueListenableBuilder(
            valueListenable: box.listenable(),
            builder: (context, box, _) {
              var tasks = box.values
                  .toList()
                  .where((task) => task.categoryId == category.id)
                  .toList();
              tasks.sort((a, b) => b.priority.compareTo(a.priority));
              if (_selectedFilter == TaskFilter.completed) {
                tasks = tasks.where((task) => task.isCompleted).toList();
              } else if (_selectedFilter == TaskFilter.pending) {
                tasks = tasks.where((task) => !task.isCompleted).toList();
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return GestureDetector(
                      key: ValueKey(task.id),
                      onLongPress: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Elimina categoria'),
                            content: const Text(
                              'Sei sicuro di voler eliminare questa categoria?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: const Text('Annulla'),
                              ),
                              TextButton(
                                onPressed: () {
                                  Taskds().deleteTask(task.id);
                                  Navigator.of(context).pop();
                                },
                                child: const Text('Elimina'),
                              ),
                            ],
                          ),
                        );
                      },
                      child: TaskCard(
                        task: task,
                        onStatusChanged: (isCompleted) {
                          setState(() {
                            task.isCompleted = isCompleted;
                            Taskds().updateTask(task);
                          });
                        },
                        onPriorityChange: (priority) {
                          setState(() {
                            task.priority = priority;
                            Taskds().updateTask(task);
                          });
                        },
                      ),
                    );
                  },
                ),
              );
            },
          ),
          Card(
            margin: const EdgeInsets.all(8.0),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //serve a far combaciare il form con il pulsante e la row
                  Expanded(
                    child: Form(
                      key: _formKey,
                      child: TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          icon: Icon(Icons.task),
                          hintText: 'Nome attività',
                          labelText: 'Nome',
                        ),
                        validator: (value) {
                          if ((value == null || value.trim().isEmpty)) {
                            return 'Per favore inserisci un nome';
                          } else if (value.toString().length > 25) {
                            return 'Il nome deve essere inferiore a 25 caratteri';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      //chiude la tastiera
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Task creata con successo'),
                          ),
                        );
                        FocusScope.of(context).unfocus();
                        Taskds().updateTask(
                          Task(
                            id: DateTime.now().millisecondsSinceEpoch
                                .toString(),
                            name: _nameController.text,
                            categoryId: category.id,
                            priority: 1,
                            isCompleted: false,
                          ),
                        );
                        _nameController.clear();
                      }
                    },
                    child: const Text('Aggiungi'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
