import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:flutter/material.dart';

class InfoDialog extends StatelessWidget {
  final String message;
  const InfoDialog({super.key, required this.message});

  static Future<bool?> open(BuildContext context, String message) {
    return showDialog(
      context: context,
      builder: (context) => InfoDialog(message: message),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    return AlertDialog(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      content: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.info, color: theme.colorScheme.primary, size: 44),
                const SizedBox(width: 12),
                Expanded(child: Text(message, style: TextStyle(fontSize: 16))),
                const SizedBox(height: 16),
              ],
            ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            minimumSize: Size(100, 40),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
          ),
          onPressed: () => context.pop(true),
          child: Text(loc.ok, style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
