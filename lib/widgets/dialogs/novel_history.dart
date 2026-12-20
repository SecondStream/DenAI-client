import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/novel/novel_bloc.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/models/char.dart';
import 'package:den_ai/models/message.dart';
import 'package:den_ai/widgets/local_r_image.dart';
import 'package:den_ai/widgets/message_bubble.dart';
import 'package:den_ai/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

import 'confirmation_dialog.dart';
import 'text_edit_dialog.dart';

class NovelHistoryOverlay extends StatelessWidget {
  final AppLocalization loc;

  const NovelHistoryOverlay({super.key, required this.loc});

  bool _isUnlocked(Message msg, DateTime? lockDate) {
    if (lockDate == null) return true;
    return msg.createdAt.isAfter(lockDate);
  }

  Future<void> _showEditMessageDialog(BuildContext context, Message message, bool isDesktop) async {
    final novelBloc = context.read<NovelBloc>();

    String editableContent = message.content;
    if (message.imagePath != null && message.imagePath!.isNotEmpty) {
      final regExp = RegExp(r'!\[.*?\]\((.*?)\)');
      final matches = regExp.allMatches(editableContent);

      for (final match in matches) {
        final String extractedUrl = match.group(1) ?? '';
        if (extractedUrl.contains(message.imagePath!)) {
          editableContent = editableContent
              .replaceRange(match.start, match.end, MessageTags.img)
              .trim();
          break;
        }
      }
    }

    final newText = await TextEditDialog.open(
      context,
      editableContent,
      title: loc.editText,
      icon: Icons.edit_note,
      isDesktop: isDesktop,
    );

    if (newText != null && newText.isNotEmpty && newText != editableContent) {
      novelBloc.add(EditMessageEvent(messageId: message.id, newContent: newText));
    }
  }

  Future<void> _onDeleteMessage(BuildContext context, int messageId) async {
    final res = await ConfirmationDialog.open(
      context,
      loc.removeMessageTitle,
      loc.removeMessageAlert,
    );
    if (res == true && context.mounted) {
      context.read<NovelBloc>().add(DeleteMessageEvent(messageId: messageId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDesktop = MediaQuery.sizeOf(context).width >= 600;

    return Material(
      type: MaterialType.transparency,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1440),
            child: BlocBuilder<NovelBloc, NovelState>(
              builder: (context, state) {
                if (state is! NovelLoadSuccessState) {
                  return const SizedBox.shrink();
                }

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          Text(
                            loc.novelHistoryTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: state.messages.isEmpty
                          ? EmptyPlaceholder(icon: Icons.history_edu, label: loc.noMessages)
                          : Align(
                              alignment: Alignment.topCenter,
                              child: _buildList(
                                context,
                                state,
                                isDesktop: isDesktop,
                                shrinkWrap: state.messages.length < 10,
                              ),
                            ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    NovelLoadSuccessState state, {
    bool isDesktop = false,
    bool shrinkWrap = false,
  }) {
    final reversedMessages = state.messages.reversed.toList();
    return ListView.separated(
      reverse: true,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: reversedMessages.length,
      shrinkWrap: true,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final msg = reversedMessages[index];

        if (msg.role == MessageRole.application) {
          return _SystemHistoryTile(text: msg.content);
        }

        final isUser = msg.role == MessageRole.user;
        final unlocked = !state.isAiTyping && _isUnlocked(msg, state.lockMessageDate);

        return _DialogueHistoryTile(
          senderName: isUser
              ? (state.userCard?.name ?? 'User')
              : state.char?.type == CharType.novelNarrator
              ? null
              : (state.char?.name ?? 'Character'),
          content: msg.content,
          isUser: isUser,
          isLocked: !unlocked,
          canEdit: unlocked,
          canDelete: unlocked && isUser,
          onEdit: () => _showEditMessageDialog(context, msg, isDesktop),
          onDelete: () => _onDeleteMessage(context, msg.id),
        );
      },
    );
  }
}

class _SystemHistoryTile extends StatelessWidget {
  final String text;
  const _SystemHistoryTile({required this.text});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(Icons.swap_horiz_rounded, size: 16, color: colors.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DialogueHistoryTile extends StatelessWidget {
  final String? senderName;
  final String content;
  final bool isUser;
  final bool isLocked;
  final bool canEdit;
  final bool canDelete;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _DialogueHistoryTile({
    required this.senderName,
    required this.content,
    required this.isUser,
    required this.isLocked,
    required this.canEdit,
    required this.canDelete,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final accentColor = isUser ? colors.outline : colors.primary;
    final tileColor = isUser
        ? colors.surfaceContainer.withValues(alpha: 0.85)
        : colors.surfaceContainerHigh.withValues(alpha: 0.9);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 12),
      decoration: BoxDecoration(
        color: tileColor,
        borderRadius: BorderRadius.circular(14),
        border: Border(left: BorderSide(color: accentColor, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (senderName != null) ...[
                Text(
                  senderName!,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: isUser ? colors.onSurfaceVariant : colors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
              ],
              if (isLocked)
                Icon(
                  Icons.lock_outline_rounded,
                  size: 13,
                  color: colors.onSurfaceVariant.withValues(alpha: 0.6),
                ),
              const Spacer(),
              if (canEdit)
                IconButton(
                  visualDensity: VisualDensity.compact,
                  iconSize: 18,
                  color: colors.onSurfaceVariant,
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined),
                ),
              if (canDelete)
                IconButton(
                  visualDensity: VisualDensity.compact,
                  iconSize: 18,
                  color: colors.error,
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
            ],
          ),
          const SizedBox(height: 4),
          SelectionArea(
            child: GptMarkdown(
              content,
              useDollarSignsForLatex: true,
              style: const TextStyle(color: Colors.white, fontSize: 15, height: 1.4),
              inlinePatterns: [ItalicPattern()],
              imageBuilder: (context, imageUrl, width, height) => LocalRoundedImage(
                imagePath: imageUrl.startsWith('http')
                    ? imageUrl
                    : p.join(AppEnv.baseUrl, imageUrl),
                width: width,
                height: height,
              ),
              onLinkTap: (url, title) => launchUrl(Uri.parse(url)),
            ),
          ),
        ],
      ),
    );
  }
}
