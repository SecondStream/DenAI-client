import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/characters/characters_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/screens/chat_screen.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/character_card.dart';
import 'package:den_ai/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../widgets/app_drawer.dart';

class CharactersScreen extends StatelessWidget {
  const CharactersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<CharactersBloc>(
      create: (context) =>
          CharactersBloc(GetIt.instance.get(), context.notifyBloc)..add(LoadAllCharactersEvent()),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(loc.charactersTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add, size: 28),
                  onPressed: () {
                    context.push(AppRoutes.characterEdit).then((hasChanges) {
                      if (hasChanges == true && context.mounted) {
                        context.read<CharactersBloc>().add(LoadAllCharactersEvent());
                      }
                    });
                  },
                ),
              ],
            ),
            drawer: const AppDrawer(),

            body: SafeArea(
              child: BlocBuilder<CharactersBloc, CharactersState>(
                builder: (context, state) {
                  if (state is CharactersLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is CharactersErrorState) {
                    return Center(
                      child: Text(
                        AppLocalization.of(context).getError(state.errType, state.error),
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is CharactersLoadedState) {
                    if (state.characters.isEmpty) {
                      return EmptyPlaceholder(
                        icon: Icons.no_accounts_outlined,
                        label: loc.noCharactersMessage,
                      );
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 220,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.68,
                      ),
                      itemCount: state.characters.length,
                      itemBuilder: (context, index) {
                        final character = state.characters[index];
                        return CharacterCard(
                          character: character,
                          onPressed: (_) => _onChat(context, character),
                          onEditPressed: (_) => _onEditCharacterPressed(context, character),
                        );
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  void _onChat(BuildContext context, CharPreview character) async {
    final charactersBloc = context.read<CharactersBloc>();
    await context.push(AppRoutes.chat, arguments: ChatScreenArgs(charId: character.id));
    charactersBloc.add(LoadAllCharactersEvent());
  }

  void _onEditCharacterPressed(BuildContext context, CharPreview character) async {
    final charactersBloc = context.read<CharactersBloc>();

    await context.push(AppRoutes.characterEdit, arguments: character.id);
    charactersBloc.add(LoadAllCharactersEvent());
  }
}
