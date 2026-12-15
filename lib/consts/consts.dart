class Consts {
  static const chatTmp = -99;
  static const greetingTmp = -99;
  static const messageTmp = -2;
  static const normalCode = 200;
  static const notFoundCode = 404;
  static const unknownCode = 520;
  static const defaultChar = 'Lynx';
  static const novelNarrator = 'NovelNarrator';
  static const extensionName = 'den_ai_extensions';
  static const hiddenPromptName = 'hidden_prompt';

  static const ttsArchiveUrl = 'https://github.com/k2-fsa/sherpa-onnx/releases/download/tts-models/sherpa-onnx-supertonic-3-tts-int8-2026-05-11.tar.bz2';
  static const sttArchiveUrl = 'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-nemo-fast-conformer-transducer-be-de-en-es-fr-hr-it-pl-ru-uk-20k-int8.tar.bz2';
  static const vadUrl = 'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/silero_vad.int8.onnx';
}

class MessageTags {
  static const String urlMarker = '{url}';
  static const String imgTemplate = '\n![]($urlMarker)\n';
  static const String img = '[img]';
  static const String imgXmlStart = '<attached_image>';
  static const String imgXmlEnd = '</attached_image>';
}

class TokenLimits {
  static const int templateTokens = 3;
  static const int summaryTokens = 500;
}

class UIConsts {
  static const double workspaceWidth = 1440;
}

class DefaultSettings {
  static const int singleSettingsId = 1;

  static const describeImagePrompt = """
Analyze this image carefully. Describe what is depicted in the image in one or two concise sentences.
Do not describe style, genre, lighting, shadows, etc. Focus strictly on facts, objects, colors, and characters.
Do not add any greetings, preachy text, or commentary. Output only the description.
The answer must contain ONLY a description of the image and not a single word more.
""";
  static const String summarizePrompt = """
You are an advanced roleplay story summarizer.
Task: Update the existing story log summary with the new events from the chat logs provided below.
Keep the output extremely dense with facts, chronological, and brief. Focus on plot progression, character names, and key choices.
Be concise; do not include trivial details in the summary.
Write the summary strictly in English.
CRITICAL RULES:
1. Do not include any introductory phrases, greetings, or conclusions (e.g., NO 'Here is the summary...').
2. Start writing the summary content immediately from the first character.
3. Use a bullet-point list format for maximum density.

Summarize the lines of conversation provided, combining with the previous summary if it exists.
{{previous_summary}}
{{new_messages}}
New summary:
""";
  static const int minLenForLore = 5;
}
