part of 'novel_location_form_bloc.dart';

abstract class NovelLocationFormEvent {
  const NovelLocationFormEvent();
}

class NovelLocationFormShownEvent extends NovelLocationFormEvent {
  final int? id;
  final int novelId;
  const NovelLocationFormShownEvent(this.id, this.novelId);
}

class SubmitNovelLocationFormEvent extends NovelLocationFormEvent {
  final int? id;
  final int novelId;
  final int? characterId;
  final String title;
  final File? avatarFile;
  final CropData? cropData;
  final File? backgroundFile;
  final String greeting;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String publicKnowledge;
  final String instructions;
  final bool isPublic;
  final bool isInitial;
  final bool isSocial;
  final int? parentId;

  const SubmitNovelLocationFormEvent({
    this.id,
    required this.title,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    this.avatarFile,
    this.cropData,
    this.backgroundFile,
    required this.novelId,
    this.characterId,
    required this.greeting,
    required this.publicKnowledge,
    required this.isPublic,
    required this.isInitial,
    required this.isSocial,
    this.parentId,
  });
}

class DeleteNovelLocationEvent extends NovelLocationFormEvent {
  final int id;
  const DeleteNovelLocationEvent(this.id);
}

class CharacterChangedNovelLocationFormEvent extends NovelLocationFormEvent {
  final CharPreview? character;
  const CharacterChangedNovelLocationFormEvent(this.character);
}

class InitialChangedNovelLocationFormEvent extends NovelLocationFormEvent {
  final bool value;
  const InitialChangedNovelLocationFormEvent(this.value);
}

class PublicChangedNovelLocationFormEvent extends NovelLocationFormEvent {
  final bool value;
  const PublicChangedNovelLocationFormEvent(this.value);
}

class SocialChangedNovelLocationFormEvent extends NovelLocationFormEvent {
  final bool value;
  const SocialChangedNovelLocationFormEvent(this.value);
}
