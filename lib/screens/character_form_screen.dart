import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/models/char_media.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/dialogs/confirmation_dialog.dart';
import 'package:den_ai/widgets/sprite_slot_card.dart';
import 'package:den_ai/widgets/status.dart';
import 'package:den_ai/blocs/character_form/character_form_bloc.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/screens/persona_form_screen.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/widgets/dialogs/lorebooks_select_dialog.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:den_ai/widgets/switch_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class CharacterFormScreen extends StatefulWidget {
  final int? characterId;

  const CharacterFormScreen({super.key, this.characterId});

  @override
  State<CharacterFormScreen> createState() => _CharacterFormScreenState();
}

class _CharacterFormScreenState extends PersonaFormScreenState<CharacterFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _titleController;
  late final TextEditingController _appearanceController;
  late final TextEditingController _personalityController;
  late final TextEditingController _scenarioController;
  late final TextEditingController _greetingController;
  late final TextEditingController _promptController;
  late final TextEditingController _notesController;
  late final TextEditingController _hiddenPromptController;
  late List<int> _selectedLorebookIds;
  final Map<String, File?> _spriteFiles = {};

  File? _selectedBackgroundFile;
  bool _isFieldsInitialized = false;
  bool _hiddenPromptOpened = false;
  bool _extraOpened = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _titleController = TextEditingController();
    _appearanceController = TextEditingController();
    _personalityController = TextEditingController();
    _scenarioController = TextEditingController();
    _greetingController = TextEditingController();
    _promptController = TextEditingController();
    _notesController = TextEditingController();
    _hiddenPromptController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _titleController.dispose();
    _appearanceController.dispose();
    _personalityController.dispose();
    _scenarioController.dispose();
    _greetingController.dispose();
    _promptController.dispose();
    _notesController.dispose();
    _hiddenPromptController.dispose();
    super.dispose();
  }

  Future<void> _pickBackground() async {
    final image = await FileTool.pickImage();
    if (image != null) {
      setState(() {
        _selectedBackgroundFile = image;
      });
    }
  }

  Future<void> _pickCard(BuildContext context) async {
    final card = await FileTool.pickCard();
    if (card != null && context.mounted) {
      context.read<CharacterFormBloc>().add(
        SelectedCardEvent(card, AppEnv.baseUrl, AppStatus.of(context).embeddingsAvailable),
      );
    }
  }

  void _initializeControllersOnce(Char? char, List<int> initialBookIds, {File? avatarFile}) {
    if (char != null) {
      _nameController.text = char.name;
      _titleController.text = char.title;
      _appearanceController.text = char.appearance;
      _personalityController.text = char.personality;
      _scenarioController.text = char.scenario;
      _greetingController.text = char.greeting;
      _promptController.text = char.prompt;
      _notesController.text = char.notes;
      _hiddenPromptController.text = char.hiddenPrompt.trim();
    }
    _hiddenPromptOpened = char == null || _hiddenPromptController.text.isEmpty;
    _selectedLorebookIds = List<int>.from(initialBookIds);
    _isFieldsInitialized = true;
    if (avatarFile != null) {
      selectedAvatarFile = avatarFile;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<CharacterFormBloc>(
      create: (context) => CharacterFormBloc(
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        context.notifyBloc,
      )..add(InitCharacterFormEvent(widget.characterId)),
      child: BlocConsumer<CharacterFormBloc, CharacterFormState>(
        listener: (context, state) {
          if (state is CharacterFormSuccessState || state is CharacterDeleteSuccessState) {
            context.pop(true);
          } else if (state is CharacterFormExportCardSucessState) {
            _exportCardSave(context, loc, state.name, jsonEncode(state.json), state.image);
          }
        },
        builder: (context, state) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(
                widget.characterId != null
                    ? loc.characterFormTitleEdit
                    : loc.characterFormTitleCreate,
              ),
              actions: [
                if (state is CharacterFormLoadedState)
                  IconButton(
                    onPressed: () => _submitForm(context, state.character?.id),
                    icon: Icon(Icons.save_outlined, size: 28),
                  ),
                IconButton(
                  icon: const Icon(Icons.help_outline, size: 28),
                  onPressed: () =>
                      launchUrl(Uri.parse('${AppEnv.getSiteUrl(loc)}/denai/character')),
                ),
              ],
            ),
            body: SafeArea(
              minimum: const EdgeInsets.only(bottom: 16),
              child: Builder(
                builder: (context) {
                  if (state is CharacterFormLoadedState) {
                    CharacterFormLoadedCardState? cardState;
                    if (state is CharacterFormLoadedCardState) cardState = state;
                    if (!_isFieldsInitialized || cardState != null) {
                      _initializeControllersOnce(
                        state.character,
                        state.selectedLorebookIds,
                        avatarFile: cardState?.avatar,
                      );
                    }

                    return _buildBody(context, state);
                  }

                  if (state is CharacterFormErrorState) {
                    return Center(
                      child: Text(
                        AppLocalization.of(context).getError(state.errType, state.error),
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, CharacterFormLoadedState state) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);

    final isEditing = state.character != null;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Text(
                      loc.avatarLabel,
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
                    ),
                    const SizedBox(height: 8),
                    _buildAvatarPicker(context, theme, state.character),
                  ],
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        loc.backgroundLabel,
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: _pickBackground,
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 120,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: _buildBackgroundPreview(context, loc, theme, state.character),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _buildImportButton(context, loc, theme)),
                const SizedBox(width: 12),
                Expanded(child: _buildExportButton(context, loc, theme, state.character?.id)),
              ],
            ),
            const SizedBox(height: 10),
            _buildTextField(
              controller: _titleController,
              label: loc.charTitleLabel,
              hint: loc.charTitleHint,
              maxLines: 1,
            ),
            _buildTextField(
              controller: _nameController,
              label: loc.charNameLabel,
              hint: loc.charNameHint,
              maxLines: 1,
              validator: (v) => v!.trim().isEmpty ? loc.validationCharName : null,
            ),
            _buildTextField(
              controller: _greetingController,
              label: loc.greetingLabel,
              hint: loc.greetingHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _appearanceController,
              label: loc.appearanceLabel,
              hint: loc.appearanceHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _personalityController,
              label: loc.personalityLabel,
              hint: loc.personalityHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _scenarioController,
              label: loc.scenarioLabel,
              hint: loc.scenarioHint,
              minLines: 4,
              maxLines: 15,
            ),
            TextButton.icon(
              onPressed: () => setState(() => _extraOpened = !_extraOpened),
              label: Text(loc.extraBtn),
              icon: Icon(
                _extraOpened ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 18,
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: !_extraOpened
                  ? const SizedBox(width: double.infinity, height: 0)
                  : Column(
                      children: [
                        if (_hiddenPromptOpened)
                          _buildTextField(
                            controller: _hiddenPromptController,
                            label: loc.hiddenPromptLabel,
                            hint: loc.hiddenPromptHint,
                            minLines: 3,
                            maxLines: 10,
                          )
                        else ...[
                          SwitchTile(
                            label: loc.hiddenSwitchTitle,
                            hint: loc.hiddenSwitchSubtitle,
                            value: !_hiddenPromptOpened,
                            onChanged: (bool value) => _openHiddenPrompt(context, loc, value),
                          ),
                        ],
                        _buildTextField(
                          controller: _promptController,
                          label: loc.promptLabel,
                          hint: loc.promptHint,
                          minLines: 3,
                          maxLines: 10,
                        ),
                        _buildTextField(
                          controller: _notesController,
                          label: loc.notesLabel,
                          hint: loc.notesHint,
                          minLines: 3,
                          maxLines: 10,
                        ),
                        const SizedBox(height: 10),
                        _buildLorebookButton(context, loc, theme, state.allLorebooks),
                        const SizedBox(height: 10),
                        _buildSpritesContainer(context, loc, theme, state.character?.sprites ?? []),
                      ],
                    ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                if (isEditing) ...[
                  Expanded(
                    flex: 1,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red.shade400,
                        side: BorderSide(color: Colors.red.shade400, width: 1.5),
                      ),
                      icon: const Icon(Icons.delete_outline, size: 22),
                      label: Text(loc.delete, style: TextStyle(fontWeight: FontWeight.bold)),
                      onPressed: () async {
                        final res = await ConfirmationDialog.open(
                          context,
                          loc.removeCharConfirmTitle,
                          loc.removeCharConfirmMessage,
                        );
                        if (res == true && context.mounted) {
                          context.read<CharacterFormBloc>().add(
                            DeleteCharacterEvent(state.character!.id),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                ],
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () => _submitForm(context, state.character?.id),
                    child: Text(
                      isEditing ? loc.saveButton : loc.charCreateButton,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportButton(BuildContext context, AppLocalization loc, ThemeData theme) {
    return InkWell(
      onTap: () => _pickCard(context),
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            const Icon(Icons.person_pin_rounded, size: 20, color: Colors.grey),
            Text(
              loc.import,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: theme.textTheme.bodySmall?.fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExportButton(BuildContext context, AppLocalization loc, ThemeData theme, int? id) {
    return InkWell(
      onTap: () => _exportCard(context, loc, id),
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            const Icon(Icons.output, size: 20, color: Colors.grey),
            Text(
              loc.export,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: theme.textTheme.bodySmall?.fontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLorebookButton(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    List<Lorebook> allLorebooks,
  ) {
    return InkWell(
      onTap: () async {
        final List<int>? result = await LorebooksSelectDialog.open(
          context,
          allLorebooks,
          _selectedLorebookIds,
          context.isDesktop,
        );
        if (result != null) {
          setState(() {
            _selectedLorebookIds = result;
          });
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(color: theme.cardColor, borderRadius: BorderRadius.circular(12)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.library_books_outlined, color: theme.colorScheme.primary, size: 20),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      loc.connectedLorebooks,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _selectedLorebookIds.isEmpty
                          ? loc.noConnectedLorebooks
                          : loc.lorebookCount(_selectedLorebookIds.length),
                      style: TextStyle(color: theme.hintColor, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: theme.hintColor),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarPicker(BuildContext context, ThemeData theme, Char? character) {
    final char = character;
    final avatarUrl = selectedAvatarFile?.path ?? char?.getAvatar(AppEnv.baseUrl);
    return InkWell(
      onTap: () => handleAvatarClick(context, character),
      borderRadius: BorderRadius.circular(60),
      child: PersonaAvatar.form(avatarUrl, currentCropData ?? char?.getCropData(), theme.hintColor),
    );
  }

  Widget _buildBackgroundPreview(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    Char? character,
  ) {
    final char = character;
    final baseUrl = AppEnv.baseUrl;
    final bgUrl = char?.getBackground(baseUrl);
    if (_selectedBackgroundFile != null) {
      return Image.file(_selectedBackgroundFile!, fit: BoxFit.cover, width: double.infinity);
    }
    if (bgUrl != null) {
      return Image.file(File(bgUrl), fit: BoxFit.cover, width: double.infinity);
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.wallpaper, size: 32, color: theme.hintColor),
          const SizedBox(height: 4),
          Text(loc.selectBackground, style: TextStyle(color: theme.hintColor, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    int? minLines,
    int? maxLines,
    String? Function(String?)? validator,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextFormField(
        controller: controller,
        minLines: minLines,
        maxLines: maxLines,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          alignLabelWithHint: true,
          fillColor: theme.cardColor,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.all(12),
        ),
      ),
    );
  }

  Future<void> _exportCard(BuildContext context, AppLocalization loc, int? id) async {
    if (!_formKey.currentState!.validate()) return;
    context.read<CharacterFormBloc>().add(
      ExportCardEvent(
        baseUrl: AppEnv.baseUrl,
        id: id,
        name: _nameController.text.trim(),
        title: _titleController.text.trim(),
        appearance: _appearanceController.text.trim(),
        personality: _personalityController.text.trim(),
        scenario: _scenarioController.text.trim(),
        greeting: _greetingController.text.trim(),
        prompt: _promptController.text.trim(),
        notes: _notesController.text.trim(),
        hiddenPrompt: _hiddenPromptController.text.trim(),
        avatarFile: selectedAvatarFile,
        lorebookIds: _selectedLorebookIds,
      ),
    );
  }

  void _submitForm(BuildContext context, int? charId) {
    if (!_formKey.currentState!.validate()) return;
    context.read<CharacterFormBloc>().add(
      SubmitCharacterFormEvent(
        id: charId,
        name: _nameController.text.trim(),
        title: _titleController.text.trim(),
        appearance: _appearanceController.text.trim(),
        personality: _personalityController.text.trim(),
        scenario: _scenarioController.text.trim(),
        greeting: _greetingController.text.trim(),
        prompt: _promptController.text.trim(),
        notes: _notesController.text.trim(),
        hiddenPrompt: _hiddenPromptController.text.trim(),
        cropData: currentCropData,
        avatarFile: selectedAvatarFile,
        backgroundFile: _selectedBackgroundFile,
        lorebookIds: _selectedLorebookIds,
        spriteFiles: _spriteFiles,
      ),
    );
  }

  Future<void> _exportCardSave(
    BuildContext context,
    AppLocalization loc,
    String name,
    String json,
    Uint8List? image,
  ) async {
    final fileExt = image != null ? 'png' : 'json';

    if (Platform.isAndroid) {
      final xFile = XFile.fromData(
        image ?? utf8.encode(json),
        name: '$name.$fileExt',
        mimeType: image != null ? 'image/png' : 'application/json',
      );

      await SharePlus.instance.share(ShareParams(files: [xFile]));

      return;
    }

    final path = await FileTool.getExportPath(loc, name, fileExt);
    if (path != null) {
      final file = File(path);
      if (image != null) {
        await file.writeAsBytes(image, flush: true);
      } else {
        await file.writeAsString(json, flush: true);
      }
    }
  }

  Future<void> _openHiddenPrompt(BuildContext context, AppLocalization loc, bool value) async {
    final res = await ConfirmationDialog.open(
      context,
      loc.confirmOpenPromptTitle,
      loc.confirmOpenPromptLabel,
    );
    setState(() {
      _hiddenPromptOpened = res == true;
    });
  }

  Widget _buildSpritesContainer(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    List<CharMedia> sprites,
  ) {
    const emotion = Consts.defaultEmotion;

    final savedSprite = sprites.where((s) => s.name == emotion).firstOrNull;

    final hasLocalOverride = _spriteFiles.containsKey(emotion);
    final String? activePath = hasLocalOverride
        ? _spriteFiles[emotion]?.path
        : savedSprite?.getPath(AppEnv.baseUrl);

    final hasSprite = activePath != null && activePath.isNotEmpty;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.accessibility_new_rounded, size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                loc.charSpritesTitle,
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 112,
            height: 156,
            child: SpriteSlotCard(
              emotionName: emotion,
              imagePath: activePath,
              onPick: () => _pickSprite(emotion),
              onRemove: hasSprite ? () => _removeSprite(emotion, savedSprite != null) : null,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickSprite(String emotion) async {
    final image = await FileTool.pickImage();
    if (image != null) {
      setState(() {
        _spriteFiles[emotion] = image;
      });
    }
  }

  Future<void> _removeSprite(String emotion, bool hasSaved) async {
    setState(() {
      if (hasSaved) {
        _spriteFiles[emotion] = null;
      } else {
        _spriteFiles.remove(emotion);
      }
    });
  }
}
