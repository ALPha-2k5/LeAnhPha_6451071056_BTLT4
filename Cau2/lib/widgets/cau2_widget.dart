import 'package:flutter/material.dart';

class IncomeSlider extends StatelessWidget {
  final double value;
  final String? Function(double)? validate;
  final ValueChanged<double> onChanged;
  

  const IncomeSlider({
    super.key,
    required this.value,
    required this.validate,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mức thu nhập',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        Text(
          'Mức: ${value.toStringAsFixed(0)} tr VND',
          style: const TextStyle(color: Colors.blue, fontSize: 13),
        ),
        Slider(
          value: value,
          min: 0,
          max: 30,
          divisions: 30,
          label: '${value.toStringAsFixed(0)} tr VND',
          onChanged: onChanged,
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('0\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 11)),
            Text('10\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 11)),
            Text('20\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 11)),
            Text('30\ntr VND', textAlign: TextAlign.center, style: TextStyle(fontSize: 11)),
          ],
        ),
      ],
    );
  }
}