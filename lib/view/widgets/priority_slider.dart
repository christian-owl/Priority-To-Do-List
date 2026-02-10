import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart';
import 'package:syncfusion_flutter_core/theme.dart';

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
    return SfSliderTheme(
      data: SfSliderThemeData(
        activeTrackColor: Colors.blue[200],
        inactiveTrackColor: Colors.cyan[100],

        thumbStrokeColor: Colors.white,
        thumbStrokeWidth: 1,
        overlayColor: Colors.lightGreen[50],
      ),
      child: SfSlider(
        value: _currentValue,
        min: 1.0,
        max: 5.0,
        interval: 2,
        showTicks: true,
        minorTicksPerInterval: 1,
        enableTooltip: true,
        tooltipShape: SfPaddleTooltipShape(),
        stepSize: 1.0,
        thumbIcon: Icon(
          Icons.arrow_right_rounded,
          color: Colors.white,
          size: 20.0,
        ),
        onChanged: (dynamic newValue) {
          setState(() {
            _currentValue = newValue;
          });
        },
        onChangeEnd: (dynamic newValue) {
          widget.onChange(newValue.round());
        },
      ),
    );
  }
}
