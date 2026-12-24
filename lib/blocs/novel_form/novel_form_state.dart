part of 'novel_form_bloc.dart';

abstract class NovelFormState {}

class NovelFormInitialState extends NovelFormState {}

class NovelFormLoadingState extends NovelFormState {}

class NovelFormLoadSuccessState extends NovelFormState {
  final Novel? novel;
  final List<Lorebook> allLorebooks;
  final List<int> selectedLorebookIds;
  NovelFormLoadSuccessState({
    this.novel,
    required this.allLorebooks,
    required this.selectedLorebookIds,
  });

  NovelFormLoadSuccessState copy() {
    return NovelFormLoadSuccessState(
      novel: novel,
      allLorebooks: List.from(allLorebooks),
      selectedLorebookIds: List.from(selectedLorebookIds),
    );
  }
}

class NovelFormExportSuccessState extends NovelFormState {
  final String name;
  final Uint8List arrayBytes;

  NovelFormExportSuccessState({required this.name, required this.arrayBytes});
}

class NovelFormErrorState extends NovelFormState {
  final ErrType errType;
  final Object error;

  NovelFormErrorState(this.errType, this.error);
}

class NovelFormSaveSuccessState extends NovelFormState {}

class NovelFormDeleteSuccessState extends NovelFormState {}
