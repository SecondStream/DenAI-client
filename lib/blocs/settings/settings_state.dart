part of 'settings_bloc.dart';

abstract class SettingsState {}

class SettingsInitialState extends SettingsState {}

class SettingsLoadingState extends SettingsState {}

class SettingsErrorState extends SettingsState {
  final ErrType errType;
  final Object error;

  SettingsErrorState(this.errType, this.error);
}

class SettingsProviderSaveSuccess extends SettingsState {
  final List<ModelInfo> models;
  final List<ModelInfo> visionModels;
  final List<ModelInfo> embeddingModels;
  final SettingsBase settings;
  final ActiveModels activeModels;

  SettingsProviderSaveSuccess({
    required this.models,
    required this.visionModels,
    required this.embeddingModels,
    required this.settings,
    required this.activeModels
  });
}

class SettingsLoadedState extends SettingsState {
  final List<ModelInfo> models;
  final List<ModelInfo> visionModels;
  final List<ModelInfo> embeddingModels;
  final List<TokenizerInfo> tokenizers;
  final List<Provider> providers;
  final SettingsBase settings;
  final ActiveModels activeModels;
  final bool fileModelsAvailable;

  SettingsLoadedState({
    required this.models,
    required this.visionModels,
    required this.embeddingModels,
    required this.tokenizers,
    required this.settings,
    required this.providers,
    required this.activeModels,
    required this.fileModelsAvailable,
  });

  SettingsLoadedState copyWith({
    List<ModelInfo>? models,
    List<ModelInfo>? visionModels,
    List<ModelInfo>? embeddingModels,
    List<TokenizerInfo>? tokenizers,
    SettingsBase? settings,
    List<Provider>? providers,
    ActiveModels? activeModels,
    bool? fileModelsAvailable,
  }) {
    return SettingsLoadedState(
      models: models ?? this.models.toList(),
      visionModels: visionModels ?? this.visionModels.toList(),
      embeddingModels: embeddingModels ?? this.embeddingModels.toList(),
      tokenizers: tokenizers ?? this.tokenizers.toList(),
      settings: settings ?? this.settings.copyWith(),
      providers: providers ?? this.providers.toList(),
      activeModels: activeModels ?? this.activeModels.copyWith(),
      fileModelsAvailable: fileModelsAvailable ?? this.fileModelsAvailable,
    );
  }
}

class SettingsSaveSuccess extends SettingsState {}
