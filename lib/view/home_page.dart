import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todolist/datasources/category_ds.dart';
import 'package:todolist/models/category.dart';
import 'package:todolist/utils/strings.dart';
import 'package:todolist/view/widgets/category_card.dart';
import 'package:todolist/view/widgets/create_bottom_sheet.dart';

class ToDoListHomePage extends StatefulWidget {
  const ToDoListHomePage({super.key, required this.title});

  final String title;

  @override
  State<ToDoListHomePage> createState() => _ToDoListHomePageState();
}

class _ToDoListHomePageState extends State<ToDoListHomePage> {
  var box = Hive.box<Category>('category_box');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        toolbarHeight: 80,
        title: Text(widget.title),
        titleTextStyle: const TextStyle(
          fontSize: 25,
          color: Colors.black,
          fontFamily: Strings.appFont,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, box, _) {
          var categories = box.values.toList();
          categories.sort((a, b) => b.priority.compareTo(a.priority));
          return GridView.builder(
            itemCount: categories.length,
            padding: const EdgeInsets.all(8.0),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, index) {
              var c = categories[index];
              return GestureDetector(
                //dice a flutter di usare una chiave per identificare univocamente ogni widget nella lista,
                //in questo modo quando si aggiorna la lista flutter sa quale widget aggiornare e non deve ricostruire tutta la lista
                key: ValueKey(c.id),
                onTap: () {
                  Navigator.pushNamed(context, '/category', arguments: c);
                },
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
                            Categoryds().deleteCategory(c.id);
                            Navigator.of(context).pop();
                          },
                          child: const Text('Elimina'),
                        ),
                      ],
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(top: 3.0, bottom: 8.0),
                  child: CategoryCard(
                    category: c,
                    onSliderValueChanged: (newPriority) {
                      Categoryds().updateCategory(
                        Category(
                          id: c.id,
                          name: c.name,
                          priority: newPriority,
                          description: c.description,
                          isCompleted: c.isCompleted,
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => CreateBottomSheet(),
            isScrollControlled: true,
          );
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
