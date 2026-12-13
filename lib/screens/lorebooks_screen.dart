import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/lorebook_list/lorebook_list_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/lorebook_card.dart';
import 'package:den_ai/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../widgets/app_drawer.dart';
import 'lorebook_entries_screen.dart';

class LorebooksScreen extends StatelessWidget {
  const LorebooksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<LorebookListBloc>(
      create: (context) =>
          LorebookListBloc(GetIt.instance.get(), context.notifyBloc)..add(LoadAllLorebooksEvent()),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(loc.lorebooksTitle),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add, size: 28),
                  onPressed: () {
                    context.push(AppRoutes.lorebookEdit).then((hasChanges) {
                      if (hasChanges == true && context.mounted) {
                        context.read<LorebookListBloc>().add(LoadAllLorebooksEvent());
                      }
                    });
                  },
                ),
              ],
            ),
            drawer: const AppDrawer(),

            body: SafeArea(
              child: BlocBuilder<LorebookListBloc, LorebookListState>(
                builder: (context, state) {
                  if (state is LorebookListLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is LorebookListErrorState) {
                    return Center(
                      child: Text(
                        AppLocalization.of(context).getError(state.errType, state.error),
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is LorebookListLoadedState) {
                    if (state.lorebooks.isEmpty) {
                      return EmptyPlaceholder(
                        icon: Icons.font_download_off_outlined,
                        label: loc.noLorebooksMessage,
                      );
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 220,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: state.lorebooks.length,
                      itemBuilder: (context, index) {
                        final lorebook = state.lorebooks[index];
                        return LorebookCard(
                          lorebook: lorebook,
                          onPressed: (_) => context.push(
                            AppRoutes.loreEntries,
                            arguments: LorebookEntriesScreenArgs(lorebook.id, lorebook.name),
                          ),
                          onEditPressed: (_) => _onEditPressed(context, lorebook),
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

  void _onEditPressed(BuildContext context, Lorebook lorebook) async {
    final lorebookBloc = context.read<LorebookListBloc>();

    final hasChanges = await context.push(AppRoutes.lorebookEdit, arguments: lorebook.id);
    if (hasChanges == true) {
      lorebookBloc.add(LoadAllLorebooksEvent());
    }
  }
}
