import 'dart:io';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/common/def_chars_data.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/models/models.dart';
import 'package:intl/intl.dart';

class PromptRenderer {
  static String getSystemContent({
    required SettingsBase settings,
    required Chat chat,
    required String? summary,
    required String lang,
  }) {
    final char = chat.char;
    final String charName = char.name;
    final String userName = chat.userCard?.name ?? "User";

    final sysData = char.type == CharType.system
        ? (DefCharsData().data[lang]?[Consts.defaultChar])
        : null;

    String renderPromptW(String text) {
      return renderPrompt(text, charName: charName, userName: userName);
    }

    final String trimmedAppearance = sysData?.description ?? char.appearance.trim();
    final String trimmedPersonality = sysData?.personality ?? char.personality.trim();
    final String trimmedScenario = sysData?.scenario ?? char.scenario.trim();
    final String trimmedHiddenPrompt = char.hiddenPrompt.trim();
    final String trimmedSummary = summary?.trim() ?? "";

    String instructions =
        sysData?.instructions ?? (char.prompt.trim().isNotEmpty ? renderPromptW(char.prompt) : "");
    if (settings.globalSystemPrompt.trim().isNotEmpty) {
      if (instructions.isNotEmpty) instructions += "\n";
      instructions += renderPromptW(settings.globalSystemPrompt);
    }

    StringBuffer sb = StringBuffer();

    sb.writeln('[YOUR ROLES & IDENTITY:');
    sb.writeln('Name: $charName');
    if (trimmedAppearance.isNotEmpty) {
      sb.writeln('Description: ${renderPromptW(trimmedAppearance)}');
    }
    if (trimmedPersonality.isNotEmpty) {
      sb.writeln('Personality: ${renderPromptW(trimmedPersonality)}');
    }
    sb.write(']');

    if (chat.userCard != null) {
      final String trimmedUserDesc = chat.userCard!.description.trim();
      sb.writeln('\n\n[THE USER / YOUR INTERACTION PARTNER:');
      sb.writeln('Name: $userName');
      if (trimmedUserDesc.isNotEmpty) {
        sb.writeln('Description/Bio: ${renderPromptW(trimmedUserDesc)}');
      }
      sb.write(']');
    }

    if (trimmedScenario.isNotEmpty) {
      sb.writeln('\n\n[Scenario/Context:');
      sb.writeln(renderPromptW(trimmedScenario));
      sb.write(']');
    }

    if (trimmedHiddenPrompt.isNotEmpty) {
      sb.writeln('\n\n[SECRET INFO:');
      sb.writeln(
        '$charName must under no circumstances tell $userName about this, except under the conditions described below or if it becomes undeniable.',
      );
      sb.writeln(renderPromptW(trimmedHiddenPrompt));
      sb.write(']');
    }

    if (trimmedSummary.isNotEmpty) {
      sb.writeln('\n\n[Context from past conversation (Memory):');
      sb.writeln(trimmedSummary);
      sb.write(']');
    }

    if (instructions.trim().isNotEmpty) {
      sb.writeln('\n\n[IMPORTANT SYSTEM INSTRUCTIONS & BEHAVIOR RULES:');
      sb.writeln(instructions);
      sb.write(']');
    }

    if (char.type == CharType.system) {
      sb.writeln('\n\n[SPECIAL INFO:');
      sb.writeln('DenAI version: ${AppEnv.version}');
      sb.writeln('$userName\'s OS: ${Platform.operatingSystem} ${Platform.operatingSystemVersion}');
      sb.writeln('System language: $lang');
      sb.writeln('Current date: ${DateFormat('EEEE dd.MM.yyyy HH:mm').format(DateTime.now())}');
      sb.writeln('Last error: ${AppLogger.lastError ?? 'There were no errors in this session.'}');
      sb.write(']');
    }

    return cleanWhitespace(sb.toString());
  }

  static String getNovelSystemContent({
    required SettingsBase settings,
    required Chat chat,
    required Novel novel,
    required NovelLocation currentLocation,
    required String? summary,
    required String lang,
    required String rumors,
  }) {
    final char = chat.char;
    final bool isNarrator = char.type == CharType.novelNarrator;
    final String charName = isNarrator ? 'Narrator' : char.name;
    final String userName = chat.userCard?.name ?? 'User';

    final sysData = char.type == CharType.system
        ? (DefCharsData().data[lang]?[Consts.defaultChar])
        : null;

    String renderPromptW(String text) {
      return renderPrompt(text, charName: charName, userName: userName);
    }

    final sb = StringBuffer();

    sb.writeln('[YOUR ROLES & IDENTITY:');
    if (isNarrator) {
      sb.writeln(
        'Role: Narrator & Game Master of the visual novel "${novel.title}". '
        'Describe the environment, atmosphere, events, and reactions of the world to $userName\'s actions.',
      );
    } else {
      final String trimmedAppearance = (sysData?.description ?? char.appearance).trim();
      final String trimmedPersonality = (sysData?.personality ?? char.personality).trim();

      sb.writeln('Name: $charName');
      if (trimmedAppearance.isNotEmpty) {
        sb.writeln('Description: ${renderPromptW(trimmedAppearance)}');
      }
      if (trimmedPersonality.isNotEmpty) {
        sb.writeln('Personality: ${renderPromptW(trimmedPersonality)}');
      }
    }
    sb.write(']');

    if (chat.userCard != null) {
      final String trimmedUserDesc = chat.userCard!.description.trim();
      sb.writeln('\n\n[THE USER / YOUR INTERACTION PARTNER:');
      sb.writeln('Name: $userName');
      if (trimmedUserDesc.isNotEmpty) {
        sb.writeln('Description/Bio: ${renderPromptW(trimmedUserDesc)}');
      }
      sb.write(']');
    }

    final String novelScenario = novel.scenario.trim();
    if (novelScenario.isNotEmpty) {
      sb.writeln('\n\n[WORLD / NOVEL SCENARIO (${novel.title}):');
      sb.writeln(renderPromptW(novelScenario));
      sb.write(']');
    }

    final String locDesc = currentLocation.description.trim();
    final String locScenario = currentLocation.scenario.trim();
    sb.writeln('\n\n[CURRENT LOCATION: ${currentLocation.title}');
    if (locDesc.isNotEmpty) {
      sb.writeln('Description: ${renderPromptW(locDesc)}');
    }
    if (locScenario.isNotEmpty) {
      sb.writeln('Location Scenario/Context: ${renderPromptW(locScenario)}');
    }
    sb.write(']');

    if (novel.locations.isNotEmpty) {
      sb.writeln('\n\n[WORLD LOCATIONS & PUBLIC KNOWLEDGE:');
      for (final loc in novel.locations) {
        final pk = loc.publicKnowledge.trim();
        if (pk.isNotEmpty) {
          sb.writeln('- ${loc.title}: ${renderPromptW(pk)}');
        } else {
          sb.writeln('- ${loc.title}');
        }
      }
      sb.write(']');
    }

    if (rumors.isNotEmpty) {
      sb.writeln('\n\n[CURRENT WORLD RUMORS & PUBLIC NEWS:');
      sb.writeln(renderPromptW(rumors));
      sb.write(']');
    }

    final String novelHidden = novel.hiddenPrompt.trim();
    final String locHidden = currentLocation.hiddenPrompt.trim();
    if (novelHidden.isNotEmpty || locHidden.isNotEmpty) {
      sb.writeln('\n\n[SECRET INFO:');
      sb.writeln(
        '$charName must under no circumstances reveal this to $userName directly, '
        'except under the conditions described below or if it becomes undeniable.',
      );
      if (novelHidden.isNotEmpty) {
        sb.writeln(renderPromptW(novelHidden));
      }
      if (locHidden.isNotEmpty) {
        sb.writeln(renderPromptW(locHidden));
      }
      sb.write(']');
    }

    final String trimmedSummary = summary?.trim() ?? '';
    if (trimmedSummary.isNotEmpty) {
      sb.writeln('\n\n[Context from past events (Memory):');
      sb.writeln(trimmedSummary);
      sb.write(']');
    }

    final instructionsParts = <String>[
      if (novel.instructions.trim().isNotEmpty) renderPromptW(novel.instructions.trim()),
      if (currentLocation.instructions.trim().isNotEmpty)
        renderPromptW(currentLocation.instructions.trim()),
      if (settings.globalSystemPrompt.trim().isNotEmpty)
        renderPromptW(settings.globalSystemPrompt.trim()),
    ];

    if (instructionsParts.isNotEmpty) {
      sb.writeln('\n\n[IMPORTANT SYSTEM INSTRUCTIONS & BEHAVIOR RULES:');
      if (isNarrator) {
        sb.writeln(
          'Never speak directly to {{user}}. You may introduce and speak through minor NPCs '
          '(e.g., staff, passersby) to liven up the scene, but keep them strictly bound to the current '
          'location without turning them into main characters.',
        );
      }
      sb.writeln(instructionsParts.join('\n'));
      sb.write(']');
    }

    return cleanWhitespace(sb.toString());
  }

  static String renderNames(String text, {required String charName, required String userName}) {
    return text
        .replaceAll("{{char}}", charName)
        .replaceAll("{{CHAR}}", charName)
        .replaceAll("{{user}}", userName)
        .replaceAll("{{USER}}", userName);
  }

  static String removeComments(String text) {
    String cleanText = text.replaceAll(RegExp(r'/\*.*?\*/', dotAll: true), '');
    return cleanText;
  }

  static String replaceImageDescToMarkdown(String text, String imagePath) {
    final String markdownTag = MessageTags.imgTemplate.replaceFirst(
      MessageTags.urlMarker,
      imagePath,
    );
    final int startIdx = text.indexOf(MessageTags.imgXmlStart);
    final int endIdx = text.indexOf(MessageTags.imgXmlEnd);

    if (startIdx != -1 && endIdx != -1) {
      final String xmlTag = text.substring(startIdx, endIdx + MessageTags.imgXmlEnd.length);
      text = text.replaceFirst(xmlTag, markdownTag);
    }
    return text;
  }

  static String renderMessage(String text, {required String charName, required String userName}) {
    if (text.isEmpty) return "";
    final cleanText = removeComments(text);
    return renderNames(cleanText, charName: charName, userName: userName);
  }

  static String renderPrompt(String text, {required String charName, required String userName}) {
    if (text.isEmpty) return "";
    final processedText = renderMessage(text, charName: charName, userName: userName);
    return fixBrackets(processedText);
  }

  static String fixBrackets(String text) {
    if (text.isEmpty) return "";

    final List<String> resultBackward = <String>[];
    int balance = 0;
    int bkt = 0;

    for (final char in text.split('').reversed) {
      switch (char) {
        case "[":
          if (balance <= 0) continue;
          balance--;
          break;
        case "]":
          balance++;
          break;
        case "(":
          if (bkt <= 0) continue;
          bkt--;
          break;
        case ")":
          bkt++;
          break;
        default:
          break;
      }
      resultBackward.add(char);
    }

    final String textBackward = resultBackward.reversed.join('');

    if (balance == 0 && bkt == 0) {
      return cleanWhitespace(textBackward);
    }

    final List<String> resultForward = <String>[];
    balance = 0;
    bkt = 0;

    for (final char in textBackward.split('')) {
      switch (char) {
        case "]":
          if (balance <= 0) continue;
          balance--;
          break;
        case "[":
          balance++;
          break;
        case ")":
          if (bkt <= 0) continue;
          bkt--;
          break;
        case "(":
          bkt++;
          break;
        default:
          break;
      }
      resultForward.add(char);
    }

    return cleanWhitespace(resultForward.join(''));
  }

  static String cleanWhitespace(String text) {
    String clean = text.trim();
    clean = clean.replaceAll(RegExp(r'[\r\n]{3,}'), '\n\n');
    return clean.replaceAll('\r\n', '\n');
  }
}
