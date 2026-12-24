import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/novels_list/novel_list_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/novels_list_view.dart';
import 'package:den_ai/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../widgets/app_drawer.dart';
import 'novel_locations_screen.dart';

class NovelsScreen extends StatelessWidget {
  const NovelsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<NovelListBloc>(
      create: (context) =>
          NovelListBloc(GetIt.instance.get(), context.notifyBloc)..add(LoadNovelListEvent()),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(loc.novels),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add, size: 28),
                  onPressed: () {
                    context.push(AppRoutes.novelEdit).then((hasChanges) {
                      if (hasChanges == true && context.mounted) {
                        context.read<NovelListBloc>().add(LoadNovelListEvent());
                      }
                    });
                  },
                ),
              ],
            ),
            drawer: const AppDrawer(),

            body: SafeArea(
              child: BlocBuilder<NovelListBloc, NovelListState>(
                builder: (context, state) {
                  if (state is NovelListLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is NovelListErrorState) {
                    return Center(
                      child: Text(
                        AppLocalization.of(context).getError(state.errType, state.error),
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is NovelListLoadedState) {
                    if (state.novels.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: EmptyPlaceholder(
                          icon: Icons.history_edu_outlined,
                          label: loc.noNovelsMessage,
                        ),
                      );
                    }

                    return NovelsListView(
                      novels: state.novels,
                      onNovelTap: (novel) {
                        context.push(AppRoutes.startNovel, arguments: novel.id);
                      },
                      onEditTap: (novel) => _onEditPressed(context, novel),
                      onLocationsTap: (novel) => context.push(
                        AppRoutes.locations,
                        arguments: NovelLocationsScreenArgs(
                          novelId: novel.id,
                          novelTitle: novel.title,
                        ),
                      ),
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

  void _onEditPressed(BuildContext context, NovelPreview novel) async {
    final lorebookBloc = context.read<NovelListBloc>();

    final hasChanges = await context.push(AppRoutes.novelEdit, arguments: novel.id);
    if (hasChanges == true) {
      lorebookBloc.add(LoadNovelListEvent());
    }
  }
}
