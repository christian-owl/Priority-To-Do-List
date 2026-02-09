import 'package:flutter/material.dart';

class PrioritySlider extends StatefulWidget {
  const PrioritySlider({
    super.key,
    required this.value,
    required this.onChange,
  });

  final int value; //valore priorità
  final ValueChanged<int> onChange; //callback quando il valore cambia

  @override
  State<PrioritySlider> createState() => _PrioritySliderState();
}

class _PrioritySliderState extends State<PrioritySlider> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: _currentValue,
          min: 1,
          max: 5,
          divisions: 4,
          label: _currentValue.round().toString(),
          activeColor: Colors.greenAccent[700],
          thumbColor: Colors.lightBlue[600],
          onChanged: (double newValue) {
            setState(() {
              _currentValue = newValue;
            });
          },
          onChangeEnd: (double newValue) {
            widget.onChange(newValue.round());
          },
        ),
      ],
    );
  }
}
