import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/notify/notify_bloc.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/services/chat_generation_service.dart';
import 'package:den_ai/services/lore_search_service.dart';
import 'package:den_ai/services/token_counter_service.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/services/tts_player_service.dart';
import 'package:den_ai/tools/prompt_renderer.dart';

mixin ChatHelper {
  ChatsRepository get chatRepository;
  TokenCounterService get tokenCounter;
  SettingsRepository get settingsRepository;
  LoreSearchService get loreSearchService;
  LoreVectorStorage get loreVectorStorage;
  OpenAIClient get client;
  ChatGenerationService get generationService;
  NotifyBloc get notification;
  TTSPlayerService? get ttsPlayerService;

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

      systemContent += "\n${loreMessage['content'] ?? ''}";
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
            final formattedMessage = {
              'role': msg.role == MessageRole.assistant ? 'assistant' : 'user',
              'content': content,
            };
            if (messages.length > 1 && messages[1]['role'] == formattedMessage['role']) {
              messages[1]['content'] =
                  '${formattedMessage['content']}\n---\n${messages[1]['content']}';
            } else {
              messages.insert(1, formattedMessage);
            }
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

  Future<void> sendMessage(
    int chatId,
    String text,
    SettingsBase settings,
    String lang,
    Future<String> Function(Chat chat, String? latestSummary) buildSystemContent,
    List<Lorebook> Function() resolveLorebooks,
    File? imageFile,
    String? imagePath,
  ) async {
    var imageError = false;
    try {
      if (imageFile != null && imagePath != null) {
        final model = await settingsRepository.getActiveModel(ModelType.vision, settings);
        final Uint8List imageBytes = await imageFile.readAsBytes();
        final String base64Image = base64Encode(imageBytes);
        final description = await client.describeImage(
          base64Image: base64Image,
          prompt: DefaultSettings.describeImagePrompt,
          model: model,
        );

        final imageDescription = '${MessageTags.imgXmlStart}$description${MessageTags.imgXmlEnd}';
        if (text.contains(MessageTags.img)) {
          text = text.replaceAll(MessageTags.img, imageDescription);
        } else {
          text += '\n$imageDescription';
        }
      }
    } catch (e, st) {
      notification.add(ErrorOccurredEvent(type: ErrType.image, error: e, stackTrace: st));
      imageError = true;
    }

    final userMessageId = await chatRepository.insertMessage(
      chatId: chatId,
      role: MessageRole.user,
      content: text,
      imagePath: imageError ? null : imagePath,
    );

    final chat = await chatRepository.getChatById(chatId);
    final String? latestSummaryContent =
        chat.summaries.isNotEmpty && chat.summaries.last.content.trim().isNotEmpty
        ? chat.summaries.last.content.trim()
        : null;

    final systemContent = await buildSystemContent(chat, latestSummaryContent);
    final lorebooks = resolveLorebooks();

    final messages = await getMessages(chat, systemContent, settings, text, lorebooks);
    final model = await settingsRepository.getActiveModel(ModelType.chat, settings);

    unawaited(
      generationService.requestAiResponse(
        chatId: chat.id,
        charId: chat.char.id,
        settings: settings,
        model: model,
        formattedMessages: messages,
        isNew: true,
        parentId: userMessageId,
        lastActiveMsgId: null,
        lastUserTextForError: text,
        lastUserImageForError: imageError ? null : imageFile,
        lang: lang,
      ),
    );
  }

  Future<void> regenerateMessage(
    int chatId,
    int messageId,
    SettingsBase settings,
    String lang,
    Future<String> Function(Chat chat, String? latestSummary) buildSystemContent,
    List<Lorebook> Function() resolveLorebooks,
  ) async {
    await chatRepository.updateMessageActivity(messageId, false);
    final chat = await chatRepository.getChatById(chatId);
    final message = chat.messages.firstWhere((e) => e.id == messageId);
    final String? latestSummaryContent =
        chat.summaries.isNotEmpty && chat.summaries.last.content.trim().isNotEmpty
        ? chat.summaries.last.content.trim()
        : null;
    final systemContent = await buildSystemContent(chat, latestSummaryContent);

    final userMessageText = message.parentId != null
        ? chat.messages.firstWhere((e) => e.id == message.parentId!).content
        : '';
    final messages = await getMessages(
      chat,
      systemContent,
      settings,
      userMessageText,
      resolveLorebooks(),
    );
    final model = await settingsRepository.getActiveModel(ModelType.chat, settings);
    unawaited(
      generationService.requestAiResponse(
        chatId: chat.id,
        charId: chat.char.id,
        settings: settings,
        model: model,
        formattedMessages: messages,
        isNew: false,
        parentId: message.parentId,
        lastActiveMsgId: message.id,
        lang: lang,
      ),
    );
  }

  void playTTS(int messageId, String token, String? voice, bool completed) {
    final player = ttsPlayerService;
    if (player != null && voice != null && player.isAutoEnabled.value) {
      if (completed) {
        if (player.onlyDialogue.value) {
          player.playMessage(messageId: messageId, fullText: token, voice: voice);
        } else {
          player.finishStream(realMessageId: messageId, fullText: token, voice: voice);
        }
      } else if (!player.onlyDialogue.value) {
        player.feedStream(tempMessageId: messageId, fullText: token, voice: voice);
      }
    }
  }

  void stopNotExitedTTS(List<MessageView> messages) {
    final player = ttsPlayerService;
    if (player != null && player.activeMessageId.value != null) {
      final i = messages.indexWhere((e) => e.id == player.activeMessageId.value);
      if (i < 0) player.stop();
    }
  }

  void stopIsEqualTTS(int messageId) {
    final player = ttsPlayerService;
    if (player != null &&
        player.activeMessageId.value != null &&
        player.activeMessageId.value == messageId) {
      player.stop();
    }
  }
}
