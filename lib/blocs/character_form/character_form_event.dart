part of 'character_form_bloc.dart';

abstract class CharacterFormEvent {
  const CharacterFormEvent();
}

class InitCharacterFormEvent extends CharacterFormEvent {
  final int? characterId;

  const InitCharacterFormEvent(this.characterId);
}

class SubmitCharacterFormEvent extends CharacterFormEvent {
  final int? id;
  final String name;
  final String title;
  final String appearance;
  final String personality;
  final String scenario;
  final String greeting;
  final String prompt;
  final String notes;
  final String hiddenPrompt;
  final File? avatarFile;
  final CropData? cropData;
  final File? backgroundFile;
  final List<int> lorebookIds;
  final Map<String, File?> spriteFiles;

  const SubmitCharacterFormEvent({
    this.id,
    required this.name,
    required this.title,
    required this.appearance,
    required this.personality,
    required this.scenario,
    required this.greeting,
    required this.prompt,
    required this.notes,
    required this.hiddenPrompt,
    required this.lorebookIds,
    required this.spriteFiles,
    this.avatarFile,
    this.cropData,
    this.backgroundFile,
  });
}

class ExportCardEvent extends CharacterFormEvent {
  final String baseUrl;
  final int? id;
  final String name;
  final String title;
  final String appearance;
  final String personality;
  final String scenario;
  final String greeting;
  final String prompt;
  final String notes;
  final String hiddenPrompt;
  final File? avatarFile;
  final List<int> lorebookIds;

  ExportCardEvent({
    required this.baseUrl,
    this.id,
    required this.name,
    required this.title,
    required this.appearance,
    required this.personality,
    required this.scenario,
    required this.greeting,
    required this.prompt,
    required this.notes,
    required this.hiddenPrompt,
    required this.lorebookIds,
    this.avatarFile,
  });
}

class DeleteCharacterEvent extends CharacterFormEvent {
  final int id;

  const DeleteCharacterEvent(this.id);
}

class SelectedCardEvent extends CharacterFormEvent {
  final File card;
  final String baseUrl;
  final bool loreActive;

  const SelectedCardEvent(this.card, this.baseUrl, this.loreActive);
}
