import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/novel_location_list/novel_location_list_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/screens/novel_location_form_screen.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/location_card.dart';
import 'package:den_ai/widgets/placeholder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import '../widgets/app_drawer.dart';

class NovelLocationsScreenArgs {
  final int novelId;
  final String novelTitle;

  NovelLocationsScreenArgs({required this.novelId, required this.novelTitle});
}

class NovelLocationsScreen extends StatelessWidget {
  final int novelId;
  final String novelTitle;
  NovelLocationsScreen({super.key, required NovelLocationsScreenArgs args})
    : novelId = args.novelId,
      novelTitle = args.novelTitle;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<NovelLocationListBloc>(
      create: (context) =>
          NovelLocationListBloc(GetIt.instance.get(), context.notifyBloc)
            ..add(LoadNovelLocationListEvent(novelId)),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(loc.locationsTitle(novelTitle)),
              actions: [
                IconButton(
                  icon: const Icon(Icons.add, size: 28),
                  onPressed: () {
                    context
                        .push(
                          AppRoutes.novelLocEdit,
                          arguments: NovelLocationFormScreenArgs(novelId, null),
                        )
                        .then((hasChanges) {
                          if (hasChanges == true && context.mounted) {
                            context.read<NovelLocationListBloc>().add(
                              LoadNovelLocationListEvent(novelId),
                            );
                          }
                        });
                  },
                ),
              ],
            ),
            drawer: const AppDrawer(),

            body: SafeArea(
              child: BlocBuilder<NovelLocationListBloc, NovelLocationListState>(
                builder: (context, state) {
                  if (state is NovelLocationListLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is NovelLocationListLoadedState) {
                    if (state.locations.isEmpty) {
                      return EmptyPlaceholder(
                        icon: Icons.not_listed_location_outlined,
                        label: loc.noLocationsMessage,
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
                      itemCount: state.locations.length,
                      itemBuilder: (context, index) {
                        final location = state.locations[index];
                        return LocationCard(
                          location: location,
                          onPressed: (_) => _onEditPressed(context, location),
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

  void _onEditPressed(BuildContext context, NovelLocation location) async {
    final lorebookBloc = context.read<NovelLocationListBloc>();

    final hasChanges = await context.push(
      AppRoutes.novelLocEdit,
      arguments: NovelLocationFormScreenArgs(novelId, location.id),
    );
    if (hasChanges == true) {
      lorebookBloc.add(LoadNovelLocationListEvent(novelId));
    }
  }
}
