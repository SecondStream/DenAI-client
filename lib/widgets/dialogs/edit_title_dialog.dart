import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:flutter/material.dart';

class EditTitleDialog extends StatefulWidget {
  final String initialTitle;
  final ValueChanged<String> onSave;

  const EditTitleDialog({super.key, required this.initialTitle, required this.onSave});

  static Future<bool?> open(BuildContext context, String title, ValueChanged<String> onSave) {
    return showDialog(
      context: context,
      builder: (context) => EditTitleDialog(initialTitle: title, onSave: onSave),
    );
  }

  @override
  State<EditTitleDialog> createState() => _EditTitleDialogState();
}

class _EditTitleDialogState extends State<EditTitleDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialTitle);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    widget.onSave(_controller.text.trim());
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    return Dialog(
      child: SizedBox(
        width: context.isDesktop ? 350 : double.infinity,
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Icon(Icons.edit, color: theme.colorScheme.primary, size: 22),
                  const SizedBox(width: 10),
                  Text(loc.chatTitleChange, style: TextStyle(fontSize: 20, color: Colors.white)),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _controller,
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                maxLength: 100,
                decoration: const InputDecoration(
                  counterText: '',
                ),
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(minimumSize: const Size(88, 40)),
                    child: Text(
                      loc.cancel,
                      style: TextStyle(color: theme.hintColor, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(88, 40),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    onPressed: _submit,
                    child: Text(loc.save, style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
