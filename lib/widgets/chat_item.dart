import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';

class ChatItem extends StatelessWidget {
  final ChatCard chatCard;
  final Function(int id) onPressed;
  final Function(int id) onRemovePressed;

  const ChatItem({
    super.key,
    required this.chatCard,
    required this.onPressed,
    required this.onRemovePressed,
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final chat = chatCard.chat;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: theme.cardColor,
      child: ListTile(
        leading: PersonaAvatar(chat.charPreview),
        title: Text(chat.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(
          chatCard.lastMessage != null ? chatCard.lastMessage!.content : loc.noLastMessage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: theme.hintColor),
        ),
        trailing: Tooltip(
          message: loc.deleteChatTooltip,
          child: Transform.translate(
            offset: const Offset(14.0, 0),
            child: IconButton(
              icon: Icon(Icons.delete_outline, size: 24, color: Colors.red.shade400),
              onPressed: () => onRemovePressed(chat.id),
            ),
          ),
        ),

        onTap: () => onPressed(chat.id),
      ),
    );
  }
}
