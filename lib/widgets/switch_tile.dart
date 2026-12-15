import 'package:flutter/material.dart';

class SwitchTile extends StatelessWidget {
  final String label;
  final String hint;
  final bool value;
  final ValueChanged<bool>? onChanged;

  const SwitchTile({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IntrinsicWidth(
      child: SwitchListTile(
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.symmetric(horizontal: 8),
        title: Text(label),
        subtitle: Text(hint, style: TextStyle(color: theme.hintColor, fontSize: 12)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
