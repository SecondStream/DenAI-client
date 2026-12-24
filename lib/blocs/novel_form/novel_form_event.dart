part of 'novel_form_bloc.dart';

abstract class NovelFormEvent {
  const NovelFormEvent();
}

class NovelFormShownEvent extends NovelFormEvent {
  final int? id;
  const NovelFormShownEvent(this.id);
}

class SubmitNovelFormEvent extends NovelFormEvent {
  final int? id;
  final String title;
  final File? avatarFile;
  final CropData? cropData;
  final File? backgroundFile;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final List<int> lorebookIds;


  const SubmitNovelFormEvent({
    this.id,
    required this.title,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.lorebookIds,
    this.avatarFile,
    this.cropData,
    this.backgroundFile,
  });
}

class ExportNovelFormEvent extends NovelFormEvent {
  final int? id;
  final String title;
  final File? avatarFile;
  final File? backgroundFile;
  final String description;
  final String scenario;
  final String hiddenPrompt;
  final String instructions;
  final List<int> lorebookIds;


  const ExportNovelFormEvent({
    this.id,
    required this.title,
    required this.description,
    required this.scenario,
    required this.hiddenPrompt,
    required this.instructions,
    required this.lorebookIds,
    this.avatarFile,
    this.backgroundFile,
  });
}

class ImportNovelFormEvent extends NovelFormEvent {
  final File archive;
  final bool loreActive;

  ImportNovelFormEvent({required this.archive, required this.loreActive});
}

class DeleteNovelEvent extends NovelFormEvent {
  final int id;
  const DeleteNovelEvent(this.id);
}
