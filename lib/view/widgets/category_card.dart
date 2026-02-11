import 'package:flutter/material.dart';
import 'package:todolist/models/category.dart';
import 'package:todolist/utils/strings.dart';
import 'package:todolist/view/widgets/priority_slider.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.onSliderValueChanged,
  });

  final Category category;
  final ValueChanged<int> onSliderValueChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      //taglia il contenuto sui bordi della card
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                category.name,
                style: const TextStyle(
                  fontSize: 25,
                  fontFamily: Strings.appFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              category.description,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: Strings.appFont,
                color: Color(0xFF9E9E9E),
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
            ),
            PrioritySlider(
              value: category.priority,
              onChange: onSliderValueChanged,
            ),
          ],
        ),
      ),
    );
  }
}
