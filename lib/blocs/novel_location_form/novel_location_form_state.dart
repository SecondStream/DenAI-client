part of 'novel_location_form_bloc.dart';

abstract class NovelLocationFormState {}

class NovelLocationFormInitialState extends NovelLocationFormState {}

class NovelLocationFormLoadingState extends NovelLocationFormState {}

class NovelLocationFormSuccessState extends NovelLocationFormState {
  final NovelLocation? location;
  final List<CharPreview> allCharacters;
  final int novelId;
  final bool isInitial;
  final bool isPublic;
  final bool isSocial;
  final CharPreview? selectedCharacter;
  final Map<int, String> usedCharacters;

  NovelLocationFormSuccessState({
    required this.novelId,
    this.location,
    this.allCharacters = const [],
    this.isInitial = false,
    this.isPublic = true,
    this.isSocial = false,
    this.selectedCharacter,
    this.usedCharacters = const {},
  });

  NovelLocationFormSuccessState copyWith({
    NovelLocation? location,
    bool? isInitial,
    bool? isPublic,
    bool? isSocial,
    CharPreview? selectedCharacter,
    bool resetChar = false,
  }) {
    return NovelLocationFormSuccessState(
      novelId: novelId,
      usedCharacters: usedCharacters,
      location: location ?? this.location,
      isInitial: isInitial ?? this.isInitial,
      isPublic: isPublic ?? this.isPublic,
      isSocial: isSocial ?? this.isSocial,
      allCharacters: List.from(allCharacters),
      selectedCharacter: selectedCharacter ?? (resetChar ? null : this.selectedCharacter),
    );
  }
}

class NovelLocationFormErrorState extends NovelLocationFormState {
  final ErrType errType;
  final Object error;

  NovelLocationFormErrorState(this.errType, this.error);
}

class NovelLocationFormSaveSuccessState extends NovelLocationFormState {}

class NovelLocationFormDeleteSuccessState extends NovelLocationFormState {}
