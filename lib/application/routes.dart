import 'package:den_ai/screens/character_form_screen.dart';
import 'package:den_ai/screens/characters_screen.dart';
import 'package:den_ai/screens/chat_lists_screen.dart';
import 'package:den_ai/screens/chat_screen.dart';
import 'package:den_ai/screens/lorebook_entries_screen.dart';
import 'package:den_ai/screens/lorebook_form_screen.dart';
import 'package:den_ai/screens/lorebooks_screen.dart';
import 'package:den_ai/screens/novel_form_screen.dart';
import 'package:den_ai/screens/novel_location_form_screen.dart';
import 'package:den_ai/screens/novel_locations_screen.dart';
import 'package:den_ai/screens/novel_screen.dart';
import 'package:den_ai/screens/novels_screen.dart';
import 'package:den_ai/screens/settings_screen.dart';
import 'package:den_ai/screens/start_novel_screen.dart';
import 'package:den_ai/screens/user_card_form_screen.dart';
import 'package:den_ai/screens/user_cards_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const String home = '/';
  static const String chat = '/chat';
  static const String characters = '/characters';
  static const String userCards = '/user_cards';
  static const String characterEdit = '/characters/edit';
  static const String userCardEdit = '/user_cards/edit';
  static const String settings = '/settings';
  static const String lorebooks = '/lorebooks';
  static const String lorebookEdit = '/lorebooks/edit';
  static const String loreEntries = 'lorebooks/entries';
  static const String novels = '/novels';
  static const String locations = '/locations';
  static const String novelEdit = '/novels/edit';
  static const String novelLocEdit = '/locations/edit';
  static const String startNovel = '/novels/start';
  static const String novel = '/novel';

  static Route<dynamic> createRoute(String? route, {required RouteSettings settings}) {
    return _createRoute(route ?? '', settings);
  }

  static Widget _buildByRoute(BuildContext context, String route, Object? args) {
    switch (route) {
      case home:
        return const ChatsListScreen();
      case characters:
        return const CharactersScreen();
      case userCards:
        return const UserCardsScreen();
      case characterEdit:
        return CharacterFormScreen(characterId: args as int?);
      case chat:
        return ChatScreen(args: args as ChatScreenArgs);
      case userCardEdit:
        return UserCardFormScreen(cardId: args as int?);
      case settings:
        return SettingsScreen();
      case lorebooks:
        return LorebooksScreen();
      case lorebookEdit:
        return LorebookFormScreen(lorebookId: args as int?);
      case loreEntries:
        return LorebookEntriesScreen(args: args as LorebookEntriesScreenArgs);
      case novels:
        return NovelsScreen();
      case novelEdit:
        return NovelFormScreen(novelId: args as int?);
      case locations:
        return NovelLocationsScreen(args: args as NovelLocationsScreenArgs);
      case novelLocEdit:
        return NovelLocationFormScreen(params: args as NovelLocationFormScreenArgs);
      case startNovel:
        return StartNovelScreen(novelId: args as int);
      case novel:
        return NovelScreen(sessionId: args as int);
    }
    throw Exception('Unknown route: $route');
  }

  static Route<dynamic> _createRoute<T>(String route, RouteSettings settings) {
    return MaterialPageRoute<T>(
      builder: (ctx) => _buildByRoute(ctx, route, settings.arguments),
      settings: settings,
    );
  }
}

class RouteInfo {
  final String? name;
  final Object? arguments;

  RouteInfo({this.name, this.arguments});
}

class AppRouteObserver extends NavigatorObserver {
  final ValueNotifier<RouteInfo> routeNotifier = ValueNotifier<RouteInfo>(RouteInfo());

  String? get currentRouteName => routeNotifier.value.name;
  Object? get currentArguments => routeNotifier.value.arguments;

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    _extractRoute(route);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (previousRoute != null) _extractRoute(previousRoute);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (newRoute != null) _extractRoute(newRoute);
  }

  void _extractRoute(Route<dynamic> route) {
    routeNotifier.value = RouteInfo(name: route.settings.name, arguments: route.settings.arguments);
  }
}
