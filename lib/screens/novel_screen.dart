import 'dart:io';
import 'dart:math' as math;

import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/blocs/novel/novel_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/dialogs/choice_dialog.dart';
import 'package:den_ai/widgets/locations_menu_button.dart';
import 'package:den_ai/widgets/novel_bottom_hud.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

class NovelScreen extends StatefulWidget {
  final int sessionId;

  const NovelScreen({super.key, required this.sessionId});

  @override
  State<StatefulWidget> createState() => _NovelScreenState();
}

class _NovelScreenState extends State<NovelScreen> {
  late TextEditingController _messageController;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);
    final theme = Theme.of(context);
    final isDesktop = context.isDesktop;
    return BlocProvider(
      create: (context) => NovelBloc(
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        context.notifyBloc,
      )..add(ShownNovelEvent(widget.sessionId)),
      child: BlocConsumer<NovelBloc, NovelState>(
        listener: (context, state) {
          if (state is NovelErrorState) context.pop();
        },
        builder: (context, state) {
          if (state is NovelErrorState) {
            return AppScaffold(
              showAnimatedBackground: false,
              body: Center(child: Text(loc.getError(state.errType))),
            );
          } else if (state is NovelLoadSuccessState) {
            final location = state.location;
            final char = state.char;
            final background = location.getBackground(AppEnv.baseUrl);
            final locationBg = background != null ? FileImage(File(background)) : null;

            ImageProvider? characterSprite;
            String? avatar;
            if (state.char != null) {
              avatar = state.char?.getAvatar(AppEnv.baseUrl);
              final sprite = null; //'assets/images/char.png'; // tmp
              if (sprite != null) characterSprite = AssetImage(sprite);
            }

            return AppScaffold(
              extendBodyBehindAppBar: true,
              backgroundImage: locationBg,
              backgroundBlurSigma: 0.0,
              backgroundImageOpacity: 1,
              showAnimatedBackground: locationBg == null,
              appBar: AppTopBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                shape: Border.all(width: 0, color: Colors.transparent),
                title: Text(
                  location.title,
                  style: const TextStyle(shadows: [Shadow(blurRadius: 8, color: Colors.black87)]),
                ),
                actions: [
                  LocationsMenuButton(
                    locations: state.allLocations,
                    currentLocation: state.location,
                    onLocationSelected: (location) =>
                        _gotoLocation(context, loc, location, state.location),
                  ),
                  const SizedBox(width: 12),
                  IconButton.filledTonal(
                    onPressed: () => _openHistorySheet(context),
                    tooltip: loc.dialogHistory,
                    icon: const Icon(Icons.history_edu_outlined),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.indigo.shade400,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: Size.zero,
                      iconSize: 22,
                    ),
                  ),
                ],
              ),
              body: LayoutBuilder(
                builder: (context, constraints) {
                  final isShowAvatar = characterSprite == null && char != null && char.type != CharType.novelNarrator;
                  final hudHeight = isDesktop
                      ? (constraints.maxHeight * 0.4).clamp(250.0, 450.0) + (isShowAvatar ? 290 : 0)
                      : (constraints.maxHeight * 0.5).clamp(300.0, 500.0) + (isShowAvatar ? 140 : 0);

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      // if (locationBg != null)
                      //   Image(image: locationBg, fit: BoxFit.cover, gaplessPlayback: true),

                      if (characterSprite != null)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          height: math.min(constraints.maxHeight * 0.9, 1040.0),
                          child: ClipRect(
                            child: OverflowBox(
                              maxWidth: double.infinity,
                              alignment: Alignment.bottomCenter,
                              child: Image(
                                image: characterSprite,
                                fit: BoxFit.fitHeight,
                                alignment: Alignment.bottomCenter,
                                gaplessPlayback: true,
                              ),
                            ),
                          ),
                        ),
                      // IgnorePointer(
                      //   child: DecoratedBox(
                      //     decoration: BoxDecoration(
                      //       gradient: LinearGradient(
                      //         begin: Alignment.topCenter,
                      //         end: Alignment.bottomCenter,
                      //         stops: const [0.0, 0.14, 0.65, 1.0],
                      //         colors: [
                      //           Colors.black.withValues(alpha: 0.45),
                      //           Colors.transparent,
                      //           Colors.transparent,
                      //           Colors.black.withValues(alpha: 0.75),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: SizedBox(
                          height: hudHeight,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                            child: NovelBottomHud(
                              message: state.messages.isNotEmpty ? state.messages.last : null,
                              character: state.char,
                              textController: _messageController,
                              isGenerating: state.isAiTyping,
                              isShowInput: state.chatId != null,
                              isShowAvatar: isShowAvatar,
                              onSend: () {},
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          }

          return const AppScaffold(
            showAnimatedBackground: false,
            body: Center(child: CircularProgressIndicator()),
          );
        },
      ),
    );
  }

  void _gotoLocation(
    BuildContext context,
    AppLocalization loc,
    NovelLocation to,
    NovelLocation current,
  ) async {
    final res = await ChoiceDialog.open(
      context,
      loc.moveLocationChoiceTitle(to.title),
      loc.moveLocationChoiceLabel,
      [loc.moveSolo, loc.moveWithCharacter],
    );

    if (res != null) {}
  }

  void _openHistorySheet(BuildContext context) {}
}
