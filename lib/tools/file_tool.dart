import 'dart:io';
import 'dart:isolate';

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/logger.dart';
import 'package:den_ai/common/stt_assets.dart';
import 'package:den_ai/common/tts_assets.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

import 'package:den_ai/application/l10n.dart';
import 'package:file_selector/file_selector.dart';

enum FileModelType { tts, stt }

abstract class FileTool {
  static STTModelsPath? sttModelsPath;
  static TTSModelsPath? ttsModelsPath;
  static const String _avatarsDir = 'avatars';
  static const String _backgroundsDir = 'backgrounds';
  static const String _attachmentsDir = 'attachments';
  static const String _spritesDir = 'sprites';
  static const String _sttDir = 'stt';
  static const String _ttsDir = 'tts';

  static const String _sttTempArchive = 'stt_tmp_archive.tar.bz2';
  static const String _ttsTempArchive = 'tts_tmp_archive.tar.bz2';
  static const String _sttTempVad = 'stt_tmp_vad.onnx';
  static String get sttArchivePathTmp => p.join(AppEnv.tempDir, _sttTempArchive);
  static String get ttsArchivePathTmp => p.join(AppEnv.tempDir, _ttsTempArchive);
  static String get sttVadPathTmp => p.join(AppEnv.tempDir, _sttTempVad);

  static Future<File?> pickImage() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'images',
      extensions: <String>['jpg', 'jpeg', 'png', 'webp'],
      uniformTypeIdentifiers: <String>['public.jpeg', 'public.png', 'public.webp'],
    );
    final XFile? file = await openFile(acceptedTypeGroups: <XTypeGroup>[typeGroup]);
    return file != null ? File(file.path) : null;
  }

  static Future<File?> pickCard() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'card v2',
      extensions: <String>['png', 'json'],
      uniformTypeIdentifiers: <String>['public.png', 'public.json'],
    );
    final XFile? file = await openFile(acceptedTypeGroups: <XTypeGroup>[typeGroup]);
    return file != null ? File(file.path) : null;
  }

  static Future<File?> pickNovel() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'Novel archive',
      extensions: <String>['zip'],
      uniformTypeIdentifiers: <String>['public.zip'],
    );
    final XFile? file = await openFile(acceptedTypeGroups: <XTypeGroup>[typeGroup]);
    return file != null ? File(file.path) : null;
  }

  static Future<XFile?> pickTokenizer() async {
    const XTypeGroup typeGroup = XTypeGroup(
      label: 'json files',
      extensions: <String>['json'],
      uniformTypeIdentifiers: <String>['tokenizer.json'],
    );
    return openFile(acceptedTypeGroups: <XTypeGroup>[typeGroup]);
  }

  static Future<String?> getExportPath(AppLocalization loc, String charName, String ext) async {
    final XTypeGroup typeGroup = XTypeGroup(label: loc.exportLabel, extensions: <String>[ext]);

    final output = await getSaveLocation(
      acceptedTypeGroups: <XTypeGroup>[typeGroup],
      suggestedName: '$charName.$ext',
      confirmButtonText: loc.export,
      canCreateDirectories: true,
    );

    return output?.path;
  }

  static Future<String?> getSaveLogPath(AppLocalization loc) async {
    final XTypeGroup typeGroup = XTypeGroup(label: 'Log files', extensions: <String>['log']);

    final output = await getSaveLocation(
      acceptedTypeGroups: <XTypeGroup>[typeGroup],
      suggestedName: 'denai.log',
      confirmButtonText: loc.save,
      canCreateDirectories: true,
    );

    return output?.path;
  }

  static Future<Directory> _getDirectory(String subDir) async {
    final Directory targetDir = Directory(p.join(AppEnv.supportDir, subDir));
    if (!await targetDir.exists()) {
      await targetDir.create(recursive: true);
    }
    return targetDir;
  }

  static Future<String> saveAttachment(File file) {
    return saveImage(file, _attachmentsDir, prefix: 'image');
  }

  static Future<String> saveAvatar(File file) {
    return saveImage(file, _avatarsDir, prefix: 'avatar');
  }

  static Future<String> saveAvatarBytes(Uint8List bytes, String extension) {
    return saveImageBytes(bytes, _avatarsDir, prefix: 'avatar', extension: extension);
  }

  static Future<String> saveBackground(File file) {
    return saveImage(file, _backgroundsDir, prefix: 'bg');
  }

  static Future<String> saveBackgroundBytes(Uint8List bytes, String extension) {
    return saveImageBytes(bytes, _backgroundsDir, prefix: 'bg', extension: extension);
  }

  static Future<String> saveSprite(File file) {
    return saveImage(file, _spritesDir, prefix: 'sprite');
  }

  static Future<String> saveSpriteBytes(Uint8List bytes, String extension) {
    return saveImageBytes(bytes, _spritesDir, prefix: 'sprite', extension: extension);
  }

  static Future<bool> saveTokenizer(XFile file, {bool replace = false}) async {
    final dir = AppEnv.tokenizersDir;
    final path = p.join(dir, file.name);
    if (!replace) {
      if (File(path).existsSync()) return false;
    }
    final Uint8List bytes = await file.readAsBytes();
    await File(path).writeAsBytes(bytes);
    return true;
  }

  static Future<String> saveImage(File file, String directoryName, {required String prefix}) async {
    return saveImageBytes(
      await file.readAsBytes(),
      directoryName,
      prefix: prefix,
      extension: p.extension(file.path),
    );
  }

  static Future<String> saveImageBytes(
    Uint8List bytes,
    String directoryName, {
    required String prefix,
    String extension = '.webp',
  }) async {
    final Directory targetFolder = await _getDirectory(directoryName);
    final int timestamp = DateTime.now().millisecondsSinceEpoch;

    late Uint8List imageBytes;
    late String ext;
    try {
      if (extension != '.webp') {
        imageBytes = await _convertToWebP(bytes);
        ext = '.webp';
      } else {
        imageBytes = bytes;
        ext = extension;
      }
    } catch (_) {
      imageBytes = bytes;
      ext = extension;
    }

    final String fileName = '${prefix}_$timestamp$ext';
    final String finalPath = p.join(targetFolder.path, fileName);
    await File(finalPath).writeAsBytes(imageBytes);
    return p.join(directoryName, fileName);
  }

  static Future<void> remove(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  static Future<void> removeList(List<String?> list, {String? from}) async {
    try {
      for (var path in list) {
        if (path != null) {
          if (from != null) path = p.join(from, path);
          await remove(path);
        }
      }
    } catch (e, st) {
      AppLogger.error('Remove files', error: e, stackTrace: st);
    }
  }

  static Future<File?> getFile(String path, {String? from}) async {
    if (from != null) path = p.join(from, path);
    final file = File(path);
    return await file.exists() ? file : null;
  }

  static Future<Uint8List> _convertToWebP(Uint8List inputBytes, {int quality = 80}) async {
    return await Isolate.run(() {
      final decoded = img.decodeImage(inputBytes);
      if (decoded == null) throw Exception();
      return Uint8List.fromList(
        img.encodeWebP(
          decoded,
          lossless: false,
          quality: quality,
          alphaQuality: quality,
          exact: false,
          method: 2,
        ),
      );
    });
  }

  static Future<void> saveModels(Map<String, Uint8List> modelFiles, FileModelType type) async {
    final Directory modelDir = await _getDirectory(type == FileModelType.tts ? _ttsDir : _sttDir);
    if (!await modelDir.exists()) {
      await modelDir.create(recursive: true);
    }
    final path = modelDir.path;
    final fileNames = type == FileModelType.tts
        ? [
            TTSAssets.predictor,
            TTSAssets.textEncoder,
            TTSAssets.vectorEstimator,
            TTSAssets.vocoder,
            TTSAssets.unicodeIndexer,
            TTSAssets.voice,
            TTSAssets.tts,
          ]
        : [STTAssets.encoder, STTAssets.decoder, STTAssets.joiner, STTAssets.tokens, STTAssets.vad];

    for (final fileName in fileNames) {
      final targetFile = File(p.join(path, fileName));
      final k = modelFiles.keys.firstWhere(
        (e) => e.contains(fileName) || e.contains(_int8Name(fileName)),
      );
      final bytes = modelFiles[k] as List<int>;
      await targetFile.writeAsBytes(bytes);
    }

    if (type == FileModelType.tts) {
      ttsModelsPath = TTSModelsPath(
        predictor: p.join(path, TTSAssets.predictor),
        textEncoder: p.join(path, TTSAssets.textEncoder),
        vectorEstimator: p.join(path, TTSAssets.vectorEstimator),
        vocoder: p.join(path, TTSAssets.vocoder),
        unicodeIndexer: p.join(path, TTSAssets.unicodeIndexer),
        voice: p.join(path, TTSAssets.voice),
        tts: p.join(path, TTSAssets.tts),
      );
    } else {
      sttModelsPath = STTModelsPath(
        encoder: p.join(path, STTAssets.encoder),
        decoder: p.join(path, STTAssets.decoder),
        joiner: p.join(path, STTAssets.joiner),
        tokens: p.join(path, STTAssets.tokens),
        vad: p.join(path, STTAssets.vad),
      );
    }
  }

  static String _int8Name(String name) {
    final parts = name.split('.');
    parts.insert(parts.length - 1, 'int8');
    return parts.join('.');
  }

  static Future<bool> checkModelFiles() async {
    if (ttsModelsPath != null && sttModelsPath != null) {
      return true;
    } else {
      final Directory modelSTTDir = await _getDirectory(_sttDir);
      final Directory modelTTSDir = await _getDirectory(_ttsDir);

      final pathSTT = modelSTTDir.path;
      final pathTTS = modelTTSDir.path;

      final sttFiles = [
        STTAssets.encoder,
        STTAssets.decoder,
        STTAssets.joiner,
        STTAssets.tokens,
        STTAssets.vad,
      ];

      for (final fileName in sttFiles) {
        final targetFile = File(p.join(pathSTT, fileName));
        if (!await targetFile.exists()) return false;
      }

      final ttsFiles = [
        TTSAssets.predictor,
        TTSAssets.textEncoder,
        TTSAssets.vectorEstimator,
        TTSAssets.vocoder,
        TTSAssets.unicodeIndexer,
        TTSAssets.voice,
        TTSAssets.tts,
      ];

      for (final fileName in ttsFiles) {
        final targetFile = File(p.join(pathTTS, fileName));
        if (!await targetFile.exists()) return false;
      }

      sttModelsPath = STTModelsPath(
        encoder: p.join(pathSTT, STTAssets.encoder),
        decoder: p.join(pathSTT, STTAssets.decoder),
        joiner: p.join(pathSTT, STTAssets.joiner),
        tokens: p.join(pathSTT, STTAssets.tokens),
        vad: p.join(pathSTT, STTAssets.vad),
      );

      ttsModelsPath = TTSModelsPath(
        predictor: p.join(pathTTS, TTSAssets.predictor),
        textEncoder: p.join(pathTTS, TTSAssets.textEncoder),
        vectorEstimator: p.join(pathTTS, TTSAssets.vectorEstimator),
        vocoder: p.join(pathTTS, TTSAssets.vocoder),
        unicodeIndexer: p.join(pathTTS, TTSAssets.unicodeIndexer),
        voice: p.join(pathTTS, TTSAssets.voice),
        tts: p.join(pathTTS, TTSAssets.tts),
      );

      return true;
    }
  }

  static Future<void> removeModels() async {
    final Directory modelSTTDir = await _getDirectory(_sttDir);
    final Directory modelTTSDir = await _getDirectory(_ttsDir);
    if (await modelSTTDir.exists()) {
      await modelSTTDir.delete(recursive: true);
      sttModelsPath = null;
    }
    if (await modelTTSDir.exists()) {
      await modelTTSDir.delete(recursive: true);
      ttsModelsPath = null;
    }
  }
}

class TTSModelsPath {
  final String predictor;
  final String textEncoder;
  final String vectorEstimator;
  final String vocoder;
  final String unicodeIndexer;
  final String voice;
  final String tts;

  TTSModelsPath({
    required this.predictor,
    required this.textEncoder,
    required this.vectorEstimator,
    required this.vocoder,
    required this.unicodeIndexer,
    required this.voice,
    required this.tts,
  });
}

class STTModelsPath {
  final String encoder;
  final String decoder;
  final String joiner;
  final String tokens;
  final String vad;

  STTModelsPath({
    required this.encoder,
    required this.decoder,
    required this.joiner,
    required this.tokens,
    required this.vad,
  });
}
