import 'dart:io';
import 'dart:math' as math;

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/application/routes.dart';
import 'package:den_ai/blocs/start_novel/start_novel_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/cropped_avatar.dart';
import 'package:den_ai/widgets/dialogs/change_card_dialog.dart';
import 'package:den_ai/widgets/dialogs/confirmation_dialog.dart';
import 'package:den_ai/widgets/dialogs/info_dialog.dart';
import 'package:den_ai/widgets/expandable_markdown.dart';
import 'package:den_ai/widgets/novel_sessions_list.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class StartNovelScreen extends StatefulWidget {
  final int novelId;

  const StartNovelScreen({super.key, required this.novelId});

  @override
  State<StartNovelScreen> createState() => _CharacterScreenContentState();
}

class _CharacterScreenContentState extends State<StartNovelScreen> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);
    final isDesktop = context.isDesktop;
    return BlocProvider<StartNovelBloc>(
      create: (_) => StartNovelBloc(
        GetIt.instance.get(),
        GetIt.instance.get(),
        context.notifyBloc,
        GetIt.instance.get(),
      )..add(StartNovelShownEvent(widget.novelId)),
      child: Builder(
        builder: (context) {
          return AppScaffold(
            appBar: isDesktop ? AppTopBar(title: Text('')) : null,
            body: SafeArea(
              top: false,
              child: BlocConsumer<StartNovelBloc, StartNovelState>(
                listener: (context, state) {
                  if (state is StartNovelCreateSuccessState) {
                    context.replaceCurrent(AppRoutes.novel, arguments: state.id);
                  }
                },
                builder: (context, state) {
                  if (state is StartNovelLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is StartNovelErrorState) {
                    return Center(child: Text(loc.getError(ErrType.loadCharacter, state.error)));
                  }
                  if (state is StartNovelLoadSuccessState) {
                    return isDesktop
                        ? _buildDesktopLayout(context, loc, state)
                        : _buildMobileLayout(context, loc, state);
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDesktopLayout(
    BuildContext context,
    AppLocalization loc,
    StartNovelLoadSuccessState state,
  ) {
    final theme = Theme.of(context);
    final novel = state.novel;
    final bgUrl = novel.getBackground(AppEnv.baseUrl);
    final avatarUrl = novel.getAvatar(AppEnv.baseUrl);
    final loc = AppLocalization.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        image: bgUrl != null
            ? DecorationImage(opacity: .1, image: FileImage(File(bgUrl)), fit: BoxFit.cover)
            : null,
        backgroundBlendMode: BlendMode.darken,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 280,
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              border: Border(right: BorderSide(color: theme.dividerColor.withValues(alpha: .05))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 1.0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: avatarUrl == null
                        ? Container(
                            width: 232,
                            height: 232,
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            child: const Icon(Icons.person, size: 54, color: Colors.grey),
                          )
                        : CroppedAvatar(
                            imageUrl: avatarUrl,
                            cropData: novel.getCropData(),
                            size: 232,
                            isCircle: false,
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                if (novel.locations.isNotEmpty) ...[
                  Text(
                    loc.locations,
                    style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(0),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: novel.locations.length,
                    itemBuilder: (context, index) {
                      final location = novel.locations[index];
                      final avatar = location.getAvatar(AppEnv.baseUrl);
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: avatar != null
                            ? CroppedAvatar(
                                imageUrl: avatar,
                                cropData: location.getCropData(),
                                size: 112,
                                isCircle: false,
                              )
                            : Container(
                                color: theme.primaryColor.withValues(alpha: .1),
                                width: 112,
                                height: 112,
                                child: Icon(Icons.photo_camera),
                              ),
                      );
                    },
                  ),
                ],

                if (novel.lorebooks.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    loc.lorebooks,
                    style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final book in novel.lorebooks)
                        ActionChip(
                          avatar: const Icon(Icons.book_rounded, size: 14),
                          label: Text(book.name),
                          onPressed: () {},
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(20.0),
              children: [
                Text(
                  novel.title,
                  style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ExpandableMarkdown(text: novel.description),
                SizedBox(height: 12),
                _buildStartButton(context, theme, loc, state),
                const SizedBox(height: 16),
                _buildWarning(context, theme, loc),
                const SizedBox(height: 16),
                const Divider(color: Colors.white10),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Icons.history_edu_outlined,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      loc.lastNovelSessions,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: NovelSessionsList(
                    sessions: state.allSessions,
                    onSessionTap: (session) => _onStartNovel(context, loc, session.id, novel),
                    onDeleteTap: (session) => _onDeleteSession(context, loc, session.id),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(
    BuildContext context,
    AppLocalization loc,
    StartNovelLoadSuccessState state,
  ) {
    final theme = Theme.of(context);
    final novel = state.novel;
    final avatar = novel.getAvatar(AppEnv.baseUrl);
    final size = MediaQuery.of(context).size;
    final bgUrl = novel.getBackground(AppEnv.baseUrl);

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverAppBar(
          expandedHeight: avatar != null ? size.height * 0.35 : null,
          pinned: true,
          // actions: [IconButton(icon: Icon(Icons.more_horiz), onPressed: () => {})],
          flexibleSpace: FlexibleSpaceBar(
            title: Container(
              alignment: Alignment.bottomCenter,
              width: size.width - 90,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                novel.title,
                style: theme.textTheme.titleMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            centerTitle: true,
            background: avatar != null
                ? Stack(
                    fit: StackFit.expand,
                    children: [
                      CroppedAvatar(
                        imageUrl: avatar,
                        cropData: novel.getCropData(),
                        size: math.max(size.width, size.height * 0.35),
                        isCircle: false,
                      ),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Colors.black87],
                          ),
                        ),
                      ),
                    ],
                  )
                : null,
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              image: bgUrl != null
                  ? DecorationImage(opacity: .1, image: FileImage(File(bgUrl)), fit: BoxFit.cover)
                  : null,
              backgroundBlendMode: BlendMode.darken,
            ),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                ExpandableMarkdown(text: novel.description),
                const SizedBox(height: 12),
                _buildStartButton(context, theme, loc, state),
                const SizedBox(height: 12),
                _buildWarning(context, theme, loc),
                const SizedBox(height: 12),
                const Divider(color: Colors.white10),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.history_edu_outlined,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      loc.lastNovelSessions,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(width: 20),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 12),
            child: NovelSessionsList(
              sessions: state.allSessions,
              onSessionTap: (session) => _onStartNovel(context, loc, session.id, novel),
              onDeleteTap: (session) => _onDeleteSession(context, loc, session.id),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWarning(BuildContext context, ThemeData theme, AppLocalization loc) {
    return Container(
      decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(12)),
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: theme.colorScheme.primary, width: 5)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(Icons.info_outline_rounded, color: theme.colorScheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(loc.novelProfileInfo)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStartButton(
    BuildContext context,
    ThemeData theme,
    AppLocalization loc,
    StartNovelLoadSuccessState state,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: theme.cardColor,
        border: BoxBorder.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.25)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Flexible(
            child: InkWell(
              onTap: () async {
                final res = await ChangeCardDialog.open(
                  context,
                  state.allUserCards,
                  state.userCard,
                );
                if (res != null && context.mounted) {
                  context.read<StartNovelBloc>().add(ChangeUserCardNovelSessionEvent(res));
                }
              },
              child: state.userCard != null
                  ? Row(
                      children: [
                        PersonaAvatar(state.userCard!, size: 40),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            state.userCard!.titleName,
                            style: TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: theme.colorScheme.primary.withValues(alpha: .15),
                          child: Icon(Icons.person_off_outlined, color: theme.hintColor),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            loc.selectProfileLabel,
                            style: TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            flex: context.isDesktop ? 2 : 1,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(loc.startNewNovel),
              onPressed: () => _onStartNovel(context, loc, null, state.novel),
            ),
          ),
        ],
      ),
    );
  }

  void _onStartNovel(BuildContext context, AppLocalization loc, int? sessionId, Novel novel) {
    if (novel.locations.isEmpty) {
      InfoDialog.open(context, loc.noLocationWarning);
      return;
    }
    if (sessionId != null) {
      context.replaceCurrent(AppRoutes.novel, arguments: sessionId);
    } else {
      context.read<StartNovelBloc>().add(StartNovelCreateSessionEvent(novel.id));
    }
  }

  void _onDeleteSession(BuildContext context, AppLocalization loc, int sid) async {
    final chatsListBloc = context.read<StartNovelBloc>();
    final res = await ConfirmationDialog.open(
      context,
      loc.removeNovelSessionConfirmTitle,
      loc.removeNovelSessionConfirmMessage,
    );
    if (res == true) chatsListBloc.add(DeleteNovelSessionEvent(sid));
  }
}
