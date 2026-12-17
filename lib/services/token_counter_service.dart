import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'package:flutter/services.dart';
import 'package:dart_sentencepiece_tokenizer/dart_sentencepiece_tokenizer.dart';

class TokenCounterService {
  Future<int> countTokens({required String text, required String tokenizerPath}) async {
    if (text.isEmpty) return 0;
    try {
      return await TokenizerWorker.countTokens(text: text, tokenizerPath: tokenizerPath);
    } catch (e) {
      return (text.length / 2).ceil();
    }
  }
}

class TokenizerWorker {
  static SendPort? _sendPort;
  static final Map<int, Completer<int>> _pendingRequests = {};
  static int _nextRequestId = 0;

  static Future<void> _ensureStarted() async {
    if (_sendPort != null) return;

    final receivePort = ReceivePort();
    await Isolate.spawn(_isolateEntry, receivePort.sendPort);

    final completer = Completer<SendPort>();
    receivePort.listen((message) {
      if (message is SendPort) {
        completer.complete(message);
      } else if (message is Map) {
        final int id = message['id'];
        final int count = message['count'];
        _pendingRequests.remove(id)?.complete(count);
      }
    });

    _sendPort = await completer.future;
  }

  static void _isolateEntry(SendPort mainSendPort) {
    final workerReceivePort = ReceivePort();
    mainSendPort.send(workerReceivePort.sendPort);

    final Map<String, dynamic> cache = {};

    workerReceivePort.listen((message) {
      if (message is Map) {
        final int id = message['id'];
        final String path = message['path'];
        final String? jsonString = message['jsonString'];
        final String text = message['text'];

        try {
          if (!cache.containsKey(path) && jsonString != null) {
            cache[path] = TokenizerJsonLoader.fromJsonString(jsonString);
          }
          final tokenizer = cache[path];
          final int count = tokenizer.encode(text).length;
          mainSendPort.send({'id': id, 'count': count});
        } catch (e) {
          mainSendPort.send({'id': id, 'count': (text.length / 2).ceil()});
        }
      }
    });
  }

  static final Set<String> _loadedPaths = {};

  static Future<int> countTokens({
    required String text,
    required String tokenizerPath,
  }) async {
    if (text.isEmpty) return 0;
    try {
      await _ensureStarted();

      String? jsonString;
      if (!_loadedPaths.contains(tokenizerPath)) {
        jsonString = tokenizerPath.startsWith('assets/')
            ? await rootBundle.loadString(tokenizerPath)
            : await File(tokenizerPath).readAsString();
        _loadedPaths.add(tokenizerPath);
      }

      final id = _nextRequestId++;
      final completer = Completer<int>();
      _pendingRequests[id] = completer;

      _sendPort!.send({
        'id': id,
        'path': tokenizerPath,
        'jsonString': jsonString,
        'text': text,
      });

      return await completer.future;
    } catch (e) {
      return (text.length / 2).ceil();
    }
  }
}
