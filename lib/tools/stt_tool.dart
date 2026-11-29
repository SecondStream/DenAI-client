import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:sherpa_onnx/sherpa_onnx.dart';

class STTTool {
  SendPort? _workerPort;
  ReceivePort? _receivePort;
  Completer<String?>? _currentTask;
  Completer<void>? _disposeCompleter;
  bool _initAttempted = false;

  Future<void> init() async {
    if (_initAttempted) return;
    _initAttempted = true;

    final path = FileTool.sttModelsPath;
    if (path == null) {
      _initAttempted = false;
      return;
    }

    _receivePort = ReceivePort();
    final ready = Completer<SendPort?>();

    await Isolate.spawn(_workerEntry, (
    _receivePort!.sendPort,
    path.encoder,
    path.decoder,
    path.joiner,
    path.tokens,
    AppEnv.isDesktop ? 4 : 2,
    !AppEnv.isProduction,
    ));

    _receivePort!.listen((msg) {
      if (!ready.isCompleted) {
        ready.complete(msg as SendPort?);
        if (msg == null) _receivePort?.close();
        return;
      }

      if (msg == 'disposed') {
        _disposeCompleter?.complete();
        return;
      }

      _currentTask?.complete(msg as String?);
      _currentTask = null;
    });

    _workerPort = await ready.future;
  }

  Future<String?> recognize(Float32List samples) async {
    if (!_initAttempted) await init();
    if (_workerPort == null || _currentTask != null) return null;

    _currentTask = Completer<String?>();
    _workerPort!.send(TransferableTypedData.fromList([samples]));
    return _currentTask!.future;
  }

  Future<void> dispose() async {
    final workerPort = _workerPort;
    if (workerPort != null) {
      if (_currentTask != null && !_currentTask!.isCompleted) {
        _currentTask!.complete(null);
        _currentTask = null;
      }

      _disposeCompleter = Completer<void>();
      workerPort.send('dispose');

      await _disposeCompleter!.future.timeout(
        const Duration(seconds: 3),
        onTimeout: () {},
      );
    }

    _receivePort?.close();
    _receivePort = null;
    _workerPort = null;
    _disposeCompleter = null;
    _initAttempted = false;
  }

  static void _workerEntry(
      (SendPort, String, String, String, String, int, bool) args,
      ) {
    final (mainPort, encoder, decoder, joiner, tokens, threads, debug) = args;
    final workerPort = ReceivePort();

    final OfflineRecognizer recognizer;
    try {
      initBindings();
      recognizer = OfflineRecognizer(
        OfflineRecognizerConfig(
          feat: FeatureConfig(sampleRate: 16000, featureDim: 80),
          model: OfflineModelConfig(
            transducer: OfflineTransducerModelConfig(
              encoder: encoder,
              decoder: decoder,
              joiner: joiner,
            ),
            tokens: tokens,
            numThreads: threads,
            debug: debug,
            modelType: 'nemo_transducer',
          ),
          decodingMethod: 'greedy_search',
        ),
      );
    } catch (e) {
      workerPort.close();
      mainPort.send(null);
      return;
    }

    mainPort.send(workerPort.sendPort);

    workerPort.listen((msg) {
      if (msg == 'dispose') {
        recognizer.free();
        workerPort.close();
        mainPort.send('disposed');
        return;
      }

      OfflineStream? stream;
      try {
        final samples = (msg as TransferableTypedData).materialize().asFloat32List();
        stream = recognizer.createStream();
        stream.acceptWaveform(samples: samples, sampleRate: 16000);
        recognizer.decode(stream);
        mainPort.send(recognizer.getResult(stream).text);
      } catch (e) {
        mainPort.send(null);
      } finally {
        stream?.free();
      }
    });
  }
}