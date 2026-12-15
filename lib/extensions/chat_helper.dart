import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/services/lore_search_service.dart';
import 'package:den_ai/services/token_counter_service.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/tools/prompt_renderer.dart';

mixin ChatHelper {
  ChatsRepository get chatRepository;
  TokenCounterService get tokenCounter;
  SettingsRepository get settingsRepository;
  LoreSearchService get loreSearchService;
  LoreVectorStorage get loreVectorStorage;
  OpenAIClient get client;

  final Map<int, List<List<double>>> _loreVectors = {};

  Future<List<Map<String, String>>> getMessages(
    Chat chat,
    String systemContent,
    SettingsBase settings,
    String userText,
    List<Lorebook> lorebooks,
  ) async {
    var accumulatedTokens =
        (await _calculateTokens(systemContent, settings)) +
        TokenLimits.templateTokens * 2 +
        TokenLimits.summaryTokens;

    final loreMessage = lorebooks.isNotEmpty
        ? await _getLoreMessage(lorebooks, settings, userText)
        : null;
    if (loreMessage != null) {
      accumulatedTokens +=
          await _calculateTokens(loreMessage['content'] ?? '', settings) +
          TokenLimits.templateTokens;

      systemContent += "\n$loreMessage";
    }

    final messages = <Map<String, String>>[
      {'role': 'system', 'content': systemContent},
    ];
    if (accumulatedTokens < settings.maxContextTokens) {
      for (var i = chat.messages.length - 1; i >= 0; --i) {
        var msg = chat.messages[i];
        if (msg.isActive) {
          final content = PromptRenderer.renderMessage(
            msg.content,
            charName: chat.char.name,
            userName: chat.userCard?.name ?? 'User',
          );
          accumulatedTokens +=
              (await _calculateTokens(content, settings)) + TokenLimits.templateTokens;
          if (accumulatedTokens < settings.maxContextTokens) {
            messages.insert(1, {'role': msg.role.name, 'content': content});
          } else {
            break;
          }
        }
      }
    }

    return messages;
  }

  Future<Map<String, String>?> _getLoreMessage(
    List<Lorebook> lorebooks,
    SettingsBase settings,
    String text,
  ) async {
    try {
      if (lorebooks.isNotEmpty && text.length >= DefaultSettings.minLenForLore) {
        final model = await settingsRepository.getActiveModel(ModelType.embedding, settings);
        String? loreContent;
        final queryVectors = await client.getEmbeddings(
          texts: [text],
          settings: settings,
          model: model,
        );
        final queryVector = queryVectors[0];
        if (queryVector.isNotEmpty) {
          for (final book in lorebooks) {
            if (!_loreVectors.containsKey(book.id)) {
              _loreVectors[book.id] = await loreVectorStorage.loadVectors(book.id);
            }
            final vectors = _loreVectors[book.id]!;
            if (vectors.isNotEmpty) {
              final searchRes = loreSearchService.findRelevantLore(
                userInput: text,
                entriesText: book.getEntriesTexts(),
                allVectors: vectors,
                queryVector: queryVector,
              );

              if (searchRes.isNotEmpty) {
                loreContent = loreContent == null ? searchRes : '$loreContent\n\n$searchRes';
              }
            }
          }
        }

        if (loreContent != null && loreContent.isNotEmpty) {
          return {"role": "user", "content": '[BACKGROUND KNOWLEDGE: $loreContent]'};
        }

        return null;
      }
    } catch (_) {}
    return null;
  }

  List<MessageView> getActiveMessages(List<Message> messages, CharPreview char, UserCard? user) {
    final Map<int, List<Message>> byParent = {};
    for (final msg in messages) {
      var list = byParent[msg.parentId ?? -1];
      list ??= byParent[msg.parentId ?? -1] = <Message>[];
      list.add(msg);
    }

    final messageViews = <MessageView>[];
    for (final msg in messages) {
      if (msg.isActive) {
        messageViews.add(
          MessageView.fromMessage(
            msg,
            char.name,
            user?.name ?? 'User',
            msg.parentId != null ? byParent[msg.parentId]?.length ?? 1 : 1,
            msg.parentId != null ? (byParent[msg.parentId]?.indexOf(msg) ?? 0) + 1 : 1,
          ),
        );
      }
    }

    return messageViews;
  }

  Future<int> _calculateTokens(String text, SettingsBase settings) async {
    final tokens = await tokenCounter.countTokens(
      text: text,
      tokenizerPath: settings.tokenizerPath,
    );
    return tokens;
  }
}
