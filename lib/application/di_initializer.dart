import 'package:den_ai/application/routes.dart';
import 'package:den_ai/clients/openai_client.dart';
import 'package:den_ai/managers/lore_vector_storage.dart';
import 'package:den_ai/repositories/characters_repository.dart';
import 'package:den_ai/repositories/chats_repository.dart';
import 'package:den_ai/repositories/database.dart';
import 'package:den_ai/repositories/lorebooks_repository.dart';
import 'package:den_ai/repositories/novel_repository.dart';
import 'package:den_ai/repositories/provider/interceptor.dart';
import 'package:den_ai/repositories/settings_repository.dart';
import 'package:den_ai/repositories/statistics_repository.dart';
import 'package:den_ai/repositories/user_cards_repository.dart';
import 'package:den_ai/services/chat_generation_service.dart';
import 'package:den_ai/services/lore_search_service.dart';
import 'package:den_ai/services/token_counter_service.dart';
import 'package:den_ai/services/tts_player_service.dart';
import 'package:den_ai/tools/audio_record_tool.dart';
import 'package:den_ai/tools/download_tool.dart';
import 'package:den_ai/tools/russian_stress_dic.dart';
import 'package:den_ai/tools/stt_tool.dart';
import 'package:den_ai/tools/tts_tool.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DiInitializer {
  static Future<void> init() async {
    final di = GetIt.instance;

    final prefs = await SharedPreferences.getInstance();
    final secureStorage = FlutterSecureStorage();
    di.registerSingleton(prefs);
    di.registerSingleton(secureStorage);

    final dio = Dio();
    dio.interceptors.add(ErrorInterceptor());
    dio.interceptors.add(LogInterceptor());

    final database = AppDatabase();
    di.registerSingleton(AppRouteObserver());

    final client = OpenAIClient(
      defaultModel: 'google/gemma-4-31b-it',
      defaultVisionModel: 'google/gemma-4-31b-it',
      defaultEmbeddingModel: 'baai/bge-m3',
      dio: dio,
    );
    final chatsRepo = ChatsRepository(database);
    final tokenCounter = TokenCounterService();

    di.registerSingleton(LoreVectorStorage());
    di.registerSingleton(LoreSearchService());
    di.registerSingleton(tokenCounter);
    di.registerSingleton(chatsRepo);
    di.registerSingleton(client);
    di.registerSingleton(CharactersRepository(database));
    di.registerSingleton(UserCardsRepository(database));
    di.registerSingleton(SettingsRepository(database, secureStorage));
    di.registerSingleton(LorebooksRepository(database));
    di.registerSingleton(StatisticsRepository(database));
    di.registerSingleton(NovelRepository(database));
    di.registerSingleton(ChatGenerationService(client, chatsRepo, tokenCounter));
    di.registerSingleton(DownloadTool(dio));

    final dict = di.registerSingleton<RussianStressDic>(RussianStressDic());
    await dict.init();
    di.registerLazySingleton<STTTool>(() => STTTool());
    di.registerLazySingleton<AudioRecordTool>(() => AudioRecordTool());
    di.registerLazySingleton<TTSTool>(() => TTSTool());
    di.registerLazySingleton<TTSPlayerService>(() => TTSPlayerService(di.get(), di.get()));
  }
}
