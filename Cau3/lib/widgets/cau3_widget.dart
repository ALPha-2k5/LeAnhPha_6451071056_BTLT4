import 'package:flutter/material.dart';

class SoThichCheckboxList extends StatelessWidget {
  final Map<String, bool> soThich;
  final Function(String, bool) onChanged;
  final List<IconData> icons;

  const SoThichCheckboxList({
    super.key,
    required this.soThich,
    required this.onChanged,
    required this.icons,
  });

  @override
  Widget build(BuildContext context) {
    final keys = soThich.keys.toList();
    return Column(
      children: List.generate(keys.length, (i) {
        final key = keys[i];
        return CheckboxListTile(
          title: Text(key),
          secondary: Icon(icons[i % icons.length]),
          value: soThich[key],
          onChanged: (v) => onChanged(key, v ?? false),
          controlAffinity: ListTileControlAffinity.trailing,
        );
      }),
    );
  }
}