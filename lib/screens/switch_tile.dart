import 'package:flutter/material.dart';

class SwitchTile extends StatelessWidget {
  final String label;
  final String hint;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const SwitchTile({super.key, required this.label, required this.hint, required this.value, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return IntrinsicWidth(
      child: SwitchListTile(
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        subtitle: Text(hint),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
  
}