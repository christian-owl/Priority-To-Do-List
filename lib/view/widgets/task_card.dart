import 'package:flutter/material.dart';
import 'package:todolist/models/task.dart';
import 'package:todolist/utils/strings.dart';
import 'package:todolist/view/widgets/priority_slider.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onStatusChanged,
    required this.onPriorityChange,
  });

  final Task task;

  final ValueChanged<bool> onStatusChanged;
  final ValueChanged<int> onPriorityChange;

  @override
  State<StatefulWidget> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  late bool isCompleted;
  @override
  void initState() {
    super.initState();
    isCompleted = widget.task.isCompleted;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    widget.task.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontFamily: Strings.appFont,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.fade,
                  ),
                ),
                PrioritySlider(
                  value: widget.task.priority,
                  onChange: widget.onPriorityChange,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Switch(
                value: isCompleted,
                onChanged: (value) {
                  setState(() {
                    isCompleted = value;
                  });
                  widget.onStatusChanged(value);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
