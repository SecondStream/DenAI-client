import 'dart:io';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/blocs/novel_form/novel_form_bloc.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/widgets/app_scaffold.dart';
import 'package:den_ai/widgets/app_top_bar.dart';
import 'package:den_ai/widgets/dialogs/confirmation_dialog.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/screens/persona_form_screen.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/widgets/dialogs/lorebooks_select_dialog.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:url_launcher/url_launcher.dart';

class NovelFormScreen extends StatefulWidget {
  final int? novelId;

  const NovelFormScreen({super.key, this.novelId});

  @override
  State<NovelFormScreen> createState() => _NovelFormScreenState();
}

class _NovelFormScreenState extends PersonaFormScreenState<NovelFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _scenarioController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _hiddenPromptController;
  late List<int> _selectedLorebookIds;

  File? _selectedBackgroundFile;
  bool _isFieldsInitialized = false;
  bool _hiddenPromptOpened = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _scenarioController = TextEditingController();
    _instructionsController = TextEditingController();
    _hiddenPromptController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _scenarioController.dispose();
    _instructionsController.dispose();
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
    await FileTool.pickCard();
    // if (card != null && context.mounted) {
    //   context.read<CharacterFormBloc>().add(
    //     SelectedCardEvent(card, AppEnv.baseUrl, AppStatus.of(context).embeddingsAvailable),
    //   );
    // }
  }

  void _initializeControllersOnce(Novel? novel, List<int> initialBookIds, {File? avatarFile}) {
    if (novel != null) {
      _titleController.text = novel.title.trim();
      _descriptionController.text = novel.description.trim();
      _scenarioController.text = novel.scenario.trim();
      _instructionsController.text = novel.instructions.trim();
      _hiddenPromptController.text = novel.hiddenPrompt.trim();
    }
    _hiddenPromptOpened = novel == null || _hiddenPromptController.text.isEmpty;
    _selectedLorebookIds = List<int>.from(initialBookIds);
    _isFieldsInitialized = true;
    if (avatarFile != null) {
      selectedAvatarFile = avatarFile;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<NovelFormBloc>(
      create: (context) => NovelFormBloc(
        GetIt.instance.get(),
        GetIt.instance.get(),
        GetIt.instance.get(),
        context.notifyBloc,
      )..add(NovelFormShownEvent(widget.novelId)),
      child: BlocConsumer<NovelFormBloc, NovelFormState>(
        listener: (context, state) {
          if (state is NovelFormSaveSuccessState || state is NovelFormDeleteSuccessState) {
            context.pop(true);
          }
          // } else if (state is CharacterFormExportCardSucessState) {
          //   _exportCardSave(context, loc, state.name, jsonEncode(state.json), state.image);
          // }
        },
        builder: (context, state) {
          return AppScaffold(
            appBar: AppTopBar(
              title: Text(
                widget.novelId != null ? loc.novelFormTitleEdit : loc.novelFormTitleCreate,
              ),
              actions: [
                if (state is NovelFormLoadSuccessState)
                  IconButton(
                    onPressed: () => _submitForm(context, state.novel?.id),
                    icon: Icon(Icons.save_outlined, size: 28),
                  ),
                IconButton(
                  icon: const Icon(Icons.help_outline, size: 28),
                  onPressed: () => launchUrl(Uri.parse('${AppEnv.getSiteUrl(loc)}/denai/novel')),
                ),
              ],
            ),
            body: SafeArea(
              minimum: const EdgeInsets.only(bottom: 16),
              child: Builder(
                builder: (context) {
                  if (state is NovelFormLoadSuccessState) {
                    // CharacterFormLoadedCardState? cardState;
                    // if (state is CharacterFormLoadedCardState) cardState = state;
                    if (!_isFieldsInitialized /* || cardState != null*/ ) {
                      _initializeControllersOnce(
                        state.novel,
                        state.selectedLorebookIds,
                        // avatarFile: cardState?.avatar,
                      );
                    }

                    return _buildBody(context, state);
                  }

                  if (state is NovelFormErrorState) {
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

  Widget _buildBody(BuildContext context, NovelFormLoadSuccessState state) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final isDesktop = context.isDesktop;

    final isEditing = state.novel != null;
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      loc.imageLabel,
                      style: theme.textTheme.bodySmall?.copyWith(color: theme.hintColor),
                    ),
                    const SizedBox(height: 8),
                    _buildAvatarPicker(context, theme, state.novel),
                    SizedBox(height: 12),
                    _buildImportButton(context, loc, theme, isDesktop ? 180 : 120),
                    SizedBox(height: 14),
                    _buildExportButton(context, loc, theme, state.novel?.id, isDesktop ? 180 : 120),
                  ],
                ),
                SizedBox(width: isDesktop ? 16 : 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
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
                          height: isDesktop ? 303 : 223,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: _buildBackgroundPreview(context, loc, theme, state.novel),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _buildTextField(
              controller: _titleController,
              label: loc.novelTitleLabel,
              hint: loc.novelTitleHint,
              maxLines: 1,
            ),
            _buildTextField(
              controller: _descriptionController,
              label: loc.novelDescriptionLabel,
              hint: loc.novelDescriptionHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _scenarioController,
              label: loc.novelScenarioLabel,
              hint: loc.novelScenarioHint,
              minLines: 4,
              maxLines: 15,
            ),
            if (_hiddenPromptOpened)
              _buildTextField(
                controller: _hiddenPromptController,
                label: loc.hiddenPromptLabel,
                hint: loc.hiddenPromptHint,
                minLines: 3,
                maxLines: 10,
              )
            else ...[
              SwitchListTile(
                title: Text(loc.hiddenSwitchTitle),
                subtitle: Text(
                  loc.hiddenSwitchSubtitle,
                  style: TextStyle(color: theme.hintColor, fontSize: 12),
                ),
                value: !_hiddenPromptOpened,
                activeThumbColor: theme.colorScheme.primary,
                onChanged: (bool value) => _openHiddenPrompt(context, loc, value),
              ),
              //SizedBox(height: 14),
            ],
            _buildTextField(
              controller: _instructionsController,
              label: loc.novelInstructionsLabel,
              hint: loc.novelInstructionsHint,
              minLines: 3,
              maxLines: 10,
            ),
            SizedBox(height: 10),
            _buildLorebookButton(context, loc, theme, state.allLorebooks),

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
                          loc.removeNovelConfirmTitle,
                          loc.removeNovelConfirmMessage,
                        );
                        if (res == true && context.mounted) {
                          context.read<NovelFormBloc>().add(
                            DeleteNovelEvent(state.novel!.id),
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
                    onPressed: () => _submitForm(context, state.novel?.id),
                    child: Text(
                      isEditing ? loc.saveButton : loc.createButton,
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

  Widget _buildImportButton(BuildContext context, AppLocalization loc, ThemeData theme, double width) {
    return InkWell(
      onTap: () => _pickCard(context),
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        height: 48,
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            const Icon(Icons.history_edu_outlined, size: 20, color: Colors.grey),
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

  Widget _buildExportButton(BuildContext context, AppLocalization loc, ThemeData theme, int? id, double width) {
    return InkWell(
      onTap: () => _exportCard(context, loc, id),
      borderRadius: BorderRadius.circular(12),
      child: Ink(
        height: 48,
        width: width,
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

  Widget _buildAvatarPicker(BuildContext context, ThemeData theme, Persona? character) {
    final char = character;
    final avatarUrl = selectedAvatarFile?.path ?? char?.getAvatar(AppEnv.baseUrl);
    final isDesktop = context.isDesktop;
    return InkWell(
      onTap: () => handleAvatarClick(context, character),
      borderRadius: BorderRadius.circular(isDesktop ? 90 : 50),
      child: PersonaAvatar.form(
        avatarUrl,
        currentCropData ?? char?.getCropData(),
        theme.hintColor,
        size: isDesktop ? 180 : 100,
      ),
    );
  }

  Widget _buildBackgroundPreview(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    PlacedPersona? character,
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
    // if (!_formKey.currentState!.validate()) return;
    // context.read<CharacterFormBloc>().add(
    //   ExportCardEvent(
    //     baseUrl: AppEnv.baseUrl,
    //     id: id,
    //     name: _nameController.text.trim(),
    //     title: _titleController.text.trim(),
    //     appearance: _descriptionController.text.trim(),
    //     personality: _personalityController.text.trim(),
    //     scenario: _scenarioController.text.trim(),
    //     greeting: _greetingController.text.trim(),
    //     prompt: _instructionsController.text.trim(),
    //     notes: _notesController.text.trim(),
    //     hiddenPrompt: _hiddenPromptController.text.trim(),
    //     avatarFile: selectedAvatarFile,
    //     lorebookIds: _selectedLorebookIds,
    //   ),
    // );
  }

  void _submitForm(BuildContext context, int? novelId) {
    if (!_formKey.currentState!.validate()) return;
    context.read<NovelFormBloc>().add(
      SubmitNovelFormEvent(
        id: novelId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        scenario: _scenarioController.text.trim(),
        instructions: _instructionsController.text.trim(),
        hiddenPrompt: _hiddenPromptController.text.trim(),
        cropData: currentCropData,
        avatarFile: selectedAvatarFile,
        backgroundFile: _selectedBackgroundFile,
        lorebookIds: _selectedLorebookIds,
      ),
    );
  }

  // Future<void> _exportCardSave(
  //   BuildContext context,
  //   AppLocalization loc,
  //   String name,
  //   String json,
  //   Uint8List? image,
  // ) async {
  //   final fileExt = image != null ? 'png' : 'json';
  //
  //   if (Platform.isAndroid) {
  //     final xFile = XFile.fromData(
  //       image ?? utf8.encode(json),
  //       name: '$name.$fileExt',
  //       mimeType: image != null ? 'image/png' : 'application/json',
  //     );
  //
  //     await SharePlus.instance.share(ShareParams(files: [xFile]));
  //
  //     return;
  //   }
  //
  //   final path = await FileTool.getExportPath(loc, name, fileExt);
  //   if (path != null) {
  //     final file = File(path);
  //     if (image != null) {
  //       await file.writeAsBytes(image, flush: true);
  //     } else {
  //       await file.writeAsString(json, flush: true);
  //     }
  //   }
  // }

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
}
