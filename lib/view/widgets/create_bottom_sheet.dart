import 'package:flutter/material.dart';
import 'package:todolist/datasources/category_ds.dart';
import 'package:todolist/models/category.dart';
import 'package:todolist/utils/strings.dart';
import 'package:todolist/view/widgets/priority_slider.dart';

class CreateBottomSheet extends StatefulWidget {
  const CreateBottomSheet({super.key});

  @override
  State<StatefulWidget> createState() => _CreateBottomSheetState();
}

class _CreateBottomSheetState extends State<CreateBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  int _currentValue = 1;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20,
          left: 20,
          right: 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize
                .min, //usa solo lo spazio necessario per i tuoi figli
            children: [
              const Text(
                'Crea nuova categoria',
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: Strings.appFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Inserisci nome:',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: Strings.appFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.text_fields),
                  hintText: 'Nome categoria',
                  labelText: 'Nome',
                ),
                validator: (value) {
                  if ((value == null || value.trim().isEmpty)) {
                    return 'Per favore inserisci un nome';
                  }
                  return null;
                },
              ),
              const Text(
                'Inserisci descrizione:',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: Strings.appFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  icon: Icon(Icons.text_fields),
                  hintText: 'Descrizione categoria',
                  labelText: 'Descrizione',
                ),
                validator: (value) {
                  if ((value == null || value.trim().isEmpty)) {
                    return 'Per favore inserisci una descrizione';
                  }
                  return null;
                },
              ),
              const Text(
                'Seleziona priorità:',
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: Strings.appFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              PrioritySlider(
                value: _currentValue,
                onChange: (v) {
                  setState(() {
                    _currentValue = v;
                  });
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Categoria creata con successo'),
                      ),
                    );
                    Categoryds().updateCategory(
                      Category(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: _nameController.text,
                        description: _descriptionController.text,
                        priority: _currentValue,
                        isCompleted: false,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                child: const Text('Crea Categoria'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
