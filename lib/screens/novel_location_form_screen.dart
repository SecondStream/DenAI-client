import 'dart:io';
import 'package:den_ai/application/env.dart';
import 'package:den_ai/blocs/novel_location_form/novel_location_form_bloc.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/extensions/snackbar_ext.dart';
import 'package:den_ai/widgets/cropped_avatar.dart';
import 'package:den_ai/widgets/dialogs/character_picker.dart';
import 'package:den_ai/widgets/dialogs/confirmation_dialog.dart';
import 'package:den_ai/extensions/navigation_ext.dart';
import 'package:den_ai/screens/persona_form_screen.dart';
import 'package:den_ai/tools/file_tool.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/models/models.dart';
import 'package:url_launcher/url_launcher.dart';

class NovelLocationFormScreenArgs {
  final int novelId;
  final int? locationId;

  NovelLocationFormScreenArgs(this.novelId, this.locationId);
}

class NovelLocationFormScreen extends StatefulWidget {
  final int novelId;
  final int? locationId;

  NovelLocationFormScreen({super.key, required NovelLocationFormScreenArgs params})
    : novelId = params.novelId,
      locationId = params.locationId;

  @override
  State<NovelLocationFormScreen> createState() => _NovelLocationFormScreenState();
}

class _NovelLocationFormScreenState extends PersonaFormScreenState<NovelLocationFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _greetingController;
  late final TextEditingController _publicKnowledgeController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _scenarioController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _hiddenPromptController;

  File? _selectedBackgroundFile;
  bool _isFieldsInitialized = false;
  bool _hiddenPromptOpened = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _greetingController = TextEditingController();
    _publicKnowledgeController = TextEditingController();
    _descriptionController = TextEditingController();
    _scenarioController = TextEditingController();
    _instructionsController = TextEditingController();
    _hiddenPromptController = TextEditingController();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _greetingController.dispose();
    _publicKnowledgeController.dispose();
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

  Future<void> _selectCharacter(
    BuildContext context,
    List<CharPreview> characters,
    CharPreview? current,
    Map<int, String> usedCharacters,
  ) async {
    final res = await CharacterPickerSheet.show(
      context,
      characters: characters,
      currentCharacter: current,
      usedCharacters: usedCharacters,
    );

    if (res is CharacterSelectedResult && context.mounted) {
      context.read<NovelLocationFormBloc>().add(
        CharacterChangedNovelLocationFormEvent(res.character),
      );
    }
  }

  void _initializeControllersOnce(NovelLocation? location) {
    if (location != null) {
      _titleController.text = location.title.trim();
      _greetingController.text = location.greeting.trim();
      _publicKnowledgeController.text = location.publicKnowledge.trim();
      _descriptionController.text = location.description.trim();
      _scenarioController.text = location.scenario.trim();
      _instructionsController.text = location.instructions.trim();
      _hiddenPromptController.text = location.hiddenPrompt.trim();
    }
    _hiddenPromptOpened = location == null || _hiddenPromptController.text.isEmpty;
    _isFieldsInitialized = true;
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalization.of(context);

    return BlocProvider<NovelLocationFormBloc>(
      create: (context) =>
          NovelLocationFormBloc(GetIt.instance.get(), GetIt.instance.get(), context.notifyBloc)
            ..add(NovelLocationFormShownEvent(widget.locationId, widget.novelId)),
      child: BlocConsumer<NovelLocationFormBloc, NovelLocationFormState>(
        listener: (context, state) {
          if (state is NovelLocationFormSaveSuccessState ||
              state is NovelLocationFormDeleteSuccessState) {
            context.pop(true);
          }
        },
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: Text(
                widget.locationId != null ? loc.novelFormTitleEdit : loc.novelFormTitleCreate,
              ),
              actions: [
                if (state is NovelLocationFormSuccessState)
                  IconButton(
                    onPressed: () => _submitForm(
                      context,
                      state.location?.id,
                      state.novelId,
                      state.isInitial,
                      state.isPublic,
                      state.isSocial,
                      state.selectedCharacter?.id
                    ),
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
                  if (state is NovelLocationFormSuccessState) {
                    if (!_isFieldsInitialized) {
                      _initializeControllersOnce(state.location);
                    }

                    return _buildBody(context, state);
                  }

                  if (state is NovelLocationFormErrorState) {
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

  Widget _buildBody(BuildContext context, NovelLocationFormSuccessState state) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);
    final isDesktop = context.isDesktop;

    final isEditing = state.location != null;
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
                    _buildAvatarPicker(context, theme, state.location),
                    SizedBox(height: 12),
                    _buildCharacterSelectButton(
                      context,
                      loc,
                      theme,
                      state.allCharacters,
                      state.selectedCharacter,
                      state.usedCharacters,
                      isDesktop ? 160 : 120,
                    ),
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
                          height: isDesktop ? 330 : 223,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          child: _buildBackgroundPreview(context, loc, theme, state.location),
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
              label: loc.locationTitleLabel,
              hint: loc.locationTitleHint,
              maxLines: 1,
            ),
            _buildTextField(
              controller: _greetingController,
              label: loc.locationGreetingLabel,
              hint: loc.locationGreetingHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _publicKnowledgeController,
              label: loc.locationPubKnowledgeLabel,
              hint: loc.locationPubKnowledgeHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _descriptionController,
              label: loc.locationDescriptionLabel,
              hint: loc.locationDescriptionHint,
              minLines: 4,
              maxLines: 15,
            ),
            _buildTextField(
              controller: _scenarioController,
              label: loc.locationScenarioLabel,
              hint: loc.locationScenarioHint,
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
              label: loc.locationInstructionsLabel,
              hint: loc.locationInstructionsHint,
              minLines: 3,
              maxLines: 10,
            ),
            SwitchListTile(
              title: Text(loc.locationPublicLabel, textAlign: TextAlign.end),
              subtitle: Text(
                loc.locationPublicHint,
                style: TextStyle(color: theme.hintColor, fontSize: 12),
                textAlign: TextAlign.end,
              ),
              value: state.isPublic,
              activeThumbColor: theme.colorScheme.primary,
              onChanged: (bool value) {
                setState(() {
                  context.read<NovelLocationFormBloc>().add(
                    PublicChangedNovelLocationFormEvent(value),
                  );
                });
              },
            ),
            SwitchListTile(
              title: Text(loc.locationSocialLabel, textAlign: TextAlign.end),
              subtitle: Text(
                loc.locationSocialHint,
                style: TextStyle(color: theme.hintColor, fontSize: 12),
                textAlign: TextAlign.end,
              ),
              value: state.isSocial,
              activeThumbColor: theme.colorScheme.primary,
              onChanged: state.selectedCharacter != null
                  ? null
                  : (bool value) {
                      setState(() {
                        context.read<NovelLocationFormBloc>().add(
                          SocialChangedNovelLocationFormEvent(value),
                        );
                      });
                    },
            ),
            SwitchListTile(
              title: Text(loc.locationInitialLabel, textAlign: TextAlign.end),
              subtitle: Text(
                loc.locationInitialHint,
                style: TextStyle(color: theme.hintColor, fontSize: 12),
                textAlign: TextAlign.end,
              ),
              value: state.isInitial,
              activeThumbColor: theme.colorScheme.primary,
              onChanged: (bool value) {
                setState(() {
                  context.read<NovelLocationFormBloc>().add(
                    InitialChangedNovelLocationFormEvent(value),
                  );
                });
              },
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
                          loc.removeLocationConfirmTitle,
                          loc.removeLocationConfirmMessage,
                        );
                        if (res == true && context.mounted) {
                          context.read<NovelLocationFormBloc>().add(
                            DeleteNovelLocationEvent(state.location!.id),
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
                    onPressed: () => _submitForm(
                      context,
                      state.location?.id,
                      state.novelId,
                      state.isInitial,
                      state.isPublic,
                      state.isSocial,
                      state.selectedCharacter?.id
                    ),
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

  Widget _buildCharacterSelectButton(
    BuildContext context,
    AppLocalization loc,
    ThemeData theme,
    List<CharPreview> characters,
    CharPreview? current,
    Map<int, String> usedCharacters,
    double size,
  ) {
    final avatar = current?.getAvatar(AppEnv.supportDir);
    return InkWell(
      onTap: () => _selectCharacter(context, characters, current, usedCharacters),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        alignment: Alignment.center,
        clipBehavior: Clip.hardEdge,
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: current == null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_outline, size: 50, color: theme.hintColor),
                  Text(loc.charSelectTitle, style: TextStyle(color: theme.hintColor, fontSize: 12)),
                ],
              )
            : avatar != null
            ? CroppedAvatar(
                imageUrl: avatar,
                cropData: current.getCropData(),
                size: size,
                isCircle: false,
              )
            : Container(
                alignment: Alignment.center,
                child: Icon(Icons.photo_camera_outlined, size: 50, color: theme.hintColor),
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
        size: isDesktop ? 160 : 100,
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

  void _submitForm(
    BuildContext context,
    int? locationId,
    int novelId,
    bool isInitial,
    bool isPublic,
    bool isSocial,
    int? characterId,
  ) {
    if (!_formKey.currentState!.validate()) return;
    context.read<NovelLocationFormBloc>().add(
      SubmitNovelLocationFormEvent(
        id: locationId,
        novelId: novelId,
        title: _titleController.text.trim(),
        greeting: _greetingController.text.trim(),
        publicKnowledge: _publicKnowledgeController.text.trim(),
        description: _descriptionController.text.trim(),
        scenario: _scenarioController.text.trim(),
        instructions: _instructionsController.text.trim(),
        hiddenPrompt: _hiddenPromptController.text.trim(),
        cropData: currentCropData,
        avatarFile: selectedAvatarFile,
        backgroundFile: _selectedBackgroundFile,
        isInitial: isInitial,
        isPublic: isPublic,
        isSocial: isSocial,
        characterId: characterId,
      ),
    );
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
}
