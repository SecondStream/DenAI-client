import 'package:den_ai/common/def_chars_data.dart';
import 'package:den_ai/models/character_card.dart';
import 'package:flutter/material.dart';

class AppLocalization {
  final Locale locale;

  AppLocalization(this.locale);

  static AppLocalization of(BuildContext context) {
    return Localizations.of<AppLocalization>(context, AppLocalization)!;
  }

  static const Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // --- Базовые сообщения ---
      'err_load_chats': 'Failed to load chat list.',
      'err_load_chat': 'Failed to load chat.',
      'err_load_chat_history':
          'Failed to load history. The most recent chat with the selected character has been loaded instead.',
      'err_load_characters': 'Failed to load character list.',
      'err_load_character': 'Failed to load character.',
      'err_export_character': 'Error exporting character.',
      'err_save_character': 'Error saving character.',
      'err_remove_character': 'Error deleting character.',
      'err_send_message': 'Error sending message.',
      'err_load_user_cards': 'Failed to load user cards list.',
      'err_save_user_card': 'Error saving user card.',
      'err_update_card': 'Error updating card.',
      'err_switch_message': 'Error switching message.',
      'err_edit_message': 'Error editing message.',
      'err_save_message': 'Error saving message.',
      'errRemoveMessage': 'Error deleting message.',
      'err_save_summary': 'Error saving history.',
      'err_load_settings': 'Failed to load settings.',
      'err_save_settings': 'Error saving settings.',
      'err_delete_chat': 'Error deleting chat.',
      'err_save_lorebook': 'Error saving lorebook.',
      'err_delete_lorebook': 'Error deleting lorebook.',
      'err_load_lore_entries': 'Failed to load entries list.',
      'err_regenerate': 'An error occurred while regenerating the message',
      'err_recognize': 'An error occurred during audio recognition',
      'err_tts': 'Failed to play the message',
      'err_load_model': 'An error occurred while loading models',
      'error_network': 'Network error. Check your connection.',
      'err_image': 'Could not recognize the image; the character will only respond to text.',
      'err_load': 'An error occurred during loading',
      'err_save': 'An error occurred while saving',
      'err_remove': 'An error occurred during removal',
      'err_create': 'An error occurred during creation',
      'err_export': 'An error occurred during exporting',
      'error_unknown': 'An unknown error occurred.',
      'edit_text': 'Edit text',
      'cancel': 'Cancel',
      'save': 'Save',
      'delete': 'Delete',
      'no': 'No',
      'yes': 'Yes',
      'ok': 'Ok',
      'ready': 'Ready',
      'add': 'Add',
      'create_button': 'Create',
      // --- Меню ---
      'my_chats': 'My chats',
      'characters': 'Characters',
      'my_cards': 'My profiles',
      'settings': 'Settings',
      'politic_label': 'Privacy Policy',
      // --- Экран чата ---
      'no_messages': 'No messages',
      'chat_title': 'Chat with Character',
      'new_chat_tooltip': 'Start New Chat',
      'history_tooltip': 'Edit history',
      'character_typing': 'Character is typing...',
      'transition_hint': 'Changing location...',
      'character_named_thinking': '{name} is thinking...',
      'select_chat': 'Select Chat',
      'change_role_button': 'Change Role',
      'select_role_button': 'Select Role',
      'no_role': 'Without a role',
      'write_something': 'Write something...',
      'select_role_text': 'Select a role',
      'no_roles_text': 'You have no created roles yet.',
      'start_new_chat': 'Start a new chat?',
      'confirm_new_chat': 'Do you really want to start a new chat with the character?',
      'delete_chat': 'Delete Current Chat',
      'remove_message_title': 'Delete message?',
      'remove_message_alert':
          'Are you sure you want to delete the message?\nThe correspondence history after this message will also be deleted.',
      'empty_history': 'The story is still empty...',
      'history_subtitle':
          'A condensed history of your messages.\nYou can correct facts, fix AI issues, or add new lore details.',
      'history_title': 'Results of history',
      'attach_image': 'Attach an image',
      'chat_title_change': 'Chat Title',
      //  --- Экран списка чатов ---
      'chats_list_title': 'List of chats',
      'add_chat_button': '+',
      'no_chats':
          'You don’t have any active chats yet.\nTap the \'+\' in the top-right corner to select a character.',
      'no_last_message': 'No messages',
      'delete_chat_tooltip': 'Delete chat',
      'delete_chat_dialog_title': 'Deleting the chat',
      'delete_chat_dialog_message':
          'Are you sure you want to permanently delete the chat?\nThe entire conversation history will be erased.',
      // --- Экран персонажей ---
      'characters_title': 'Choose Character',
      'add_character_button': '+',
      'no_characters_message':
          'You don’t have any characters yet.\nTap the ‘+’ in the top-right corner to create a new one.',
      'edit_prompts': 'Edit character prompts',
      'chat': 'Chat',
      // --- Novel screen ---
      'novel_form_title_create': 'Create Novel',
      'novel_form_title_edit': 'Edit Novel',
      'novel_title_label': 'Novel title',
      'novel_title_hint': '',
      'image_label': 'Image',
      'novel_description_label': 'Description',
      'novel_description_hint': 'Description of the novel',
      'novel_scenario_label': 'Scenario',
      'novel_scenario_hint':
          'Overall plot: what is happening in the world and what the characters are striving for',
      'novel_instructions_label': 'Instructions',
      'novel_instructions_hint': 'Rules for the AI',
      'expand_definition': 'More',
      'fold_definition': 'Less',

      // Location creation screen
      'location_form_title_create': 'Create location',
      'location_form_title_edit': 'Edit location',
      'location_title_label': 'Location title',
      'location_title_hint': '',
      'location_description_label': 'Description',
      'location_description_hint': 'Description of the location',
      'location_greeting_label': 'Starting Greeting',
      'location_greeting_hint': 'The character’s first message in this location',
      'location_pub_knowledge_label': 'Public knowledge',
      'location_pub_knowledge_hint':
          'What other participants in the story know about this location and the character(s) present there',
      'location_scenario_label': 'Scenario',
      'location_scenario_hint': 'Scenario for this location and the character within it',
      'location_instructions_label': 'Instructions',
      'location_instructions_hint': 'Rules for the AI',
      'location_public_label': 'Public location',
      'location_public_hint':
          'Conversations with a character in this location will be publicly visible.',
      'location_social_label': 'Shared location',
      'location_social_hint': 'Other characters can be invited to this location.',
      'location_initial_label': 'Starting location',
      'location_initial_hint': 'The visual novel will begin in this location.',
      'remove_location_confirm_title': 'Delete location',
      'remove_location_confirm_message': 'Are you sure you want to delete this location?',
      'without_character': 'Without a character',
      'char_select_title': 'Character Selection',
      'char_select_label': 'Character',

      // --- Novel list screen ---
      'no_novels_message':
          'You don’t have any novels yet.\nTap the \'+\' in the top-right corner to create a new one.',
      'locations': 'Locations',
      'novels': 'Novels',
      'no_locations_message':
          'There are no locations in this novel yet.\nTap the \'+\' in the top-right corner to create a new one.',
      'locations_title': 'Locations in the novel "{novel}"',

      'novel_profile_info': 'Before you begin, make sure you have selected a profile; it will not be possible to change it later.',
      'last_novel_sessions': 'Past sessions',
      'select_profile_label': 'Select profile',
      'start_new_novel': 'Start new',
      'no_location_warning': 'You need to add at least one location to the visual novel.',
      'remove_save': 'Delete save',
      'no_started_sessions': 'No started sessions',
      'dialog_history': 'Dialog history',
      'can_move_with_char': 'Can move together with the character',
      'location_menu_btn': 'Move',
      'location_back_menu_btn': 'Back',
      'move_location_choice_title': 'Moving to {title}',
      'move_location_choice_label': 'Choose how you want to move to the location.',
      'move_solo': 'Move alone',
      'move_with_character': 'With character',
      'novel_history_title': 'History of dialogue',
      'get_move_to_message':
          '[System note: {user} and {char} have moved to the location {location}.]',
      'get_return_to_message':
          '[System note: {user} and {char} moved to {guest_location}.\n'
          'Summary of events there:\n{guest_summary}\n'
          '{user} and {char} have now returned to {main_location}.]',
      'get_return_to_message_empty':
          '[System note: {user} and {char} briefly visited {guest_location} and returned.]',

      // --- Экран создания персонажа ---
      'character_form_title_create': 'Create Character',
      'character_form_title_edit': 'Edit Character',
      'char_name_label': 'Character Name',
      'char_name_hint': 'The AI will not see this field',
      'char_title_label': 'Character Title',
      'char_title_hint': '',
      'greeting_label': 'Starting Greeting',
      'greeting_hint': 'A line the character will start the chat with',
      'appearance_label': 'Description',
      'appearance_hint': 'General description of the character',
      'personality_label': 'Personality',
      'personality_hint': 'Character traits, speech style, fears',
      'scenario_label': 'Scenario',
      'scenario_hint': 'Global plot: what is happening and what the characters are striving for',
      'prompt_label': 'System Instructions',
      'prompt_hint': 'Rules for AI',
      'notes_label': 'Author\'s notes',
      'notes_hint': 'A field for notes; it has no effect on the character.',
      'hidden_prompt_label': 'Hidden prompt',
      'hidden_prompt_hint': 'A prompt that is hidden from the user to avoid spoilers.',
      'hidden_switch_title': 'Hidden prompt',
      'hidden_switch_subtitle': 'The prompt is hidden from you to avoid spoiling any secrets',
      'confirm_open_prompt_title': 'Warning: spoilers!',
      'confirm_open_prompt_label':
          'Reading the secret prompt might make the character less interesting to you. Open it?',
      'extra_btn': 'Additional',
      'char_sprite_title': 'Character sprite',
      'delete_button': 'Delete',
      'save_button': 'Save Changes',
      'change': 'Change',
      'char_create_button': 'Create Character',
      'validation_сhar_name': 'Enter a name',
      'validation_title': 'Enter a title',
      'avatar_label': 'Avatar',
      'background_label': 'Background image',
      'select_background': 'Select a background image',

      // --- Экран списка профилей ---
      'user_cards_title': 'My Roles (Profiles)',
      'add_user_card_button': '+',
      'no_user_cards_message':
          'You don’t have any profiles created yet.\nTap the \'+\' in the top right corner to create a new one.',
      'default_status': 'Default',
      'additional_status': 'Additional',

      // --- Форма профиля игрока ---
      'user_card_form_title_create': 'Create Profile',
      'user_card_form_title_edit': 'Edit Profile',
      'card_name_label': 'Your Name/Nickname in this Role',
      'card_name_hint': '',
      'card_title_label': 'Card Title',
      'card_title_hint': 'The AI will not see this field',
      'description_label': 'Description of your character',
      'description_hint': 'Describe yourself (appearance, lore, race)',
      'default_switch_title': 'Use as Default',
      'default_switch_subtitle': 'This role will be automatically selected for new chats',
      'card_create_button': 'Create Profile',

      // --- Экран настроек ---
      'global_settings_title': 'General AI settings',
      'section_ollama_tokenizer': 'Model and tokenizer',
      'section_context_window': 'Context window size',
      'section_sampling_params': 'Sampling Parameters',
      'section_system_prompt': 'Global Instructions',
      'section_system_template': 'System Template',
      'label_main_model': 'Primary Text Model',
      'label_vision_model': 'Vision Model',
      'label_embedding_model': 'Embedding Model',
      'label_tokenizer': 'Local Tokenizer Dictionary',
      'add_tokenizer': 'Add a dictionary',
      'replace_tokenizer_title': 'Replace Tokenizer',
      'replace_tokenizer_msg': 'A tokenizer with this name already exists. Replace it?',
      'label_provider': 'Provider',
      'label_context_limit': 'Context Token Limit',
      'label_context_size': '{num} tokens',
      'label_temperature': 'Temperature',
      'label_min_p': 'Min P',
      'label_top_p': 'Top P',
      'label_repeat_penalty': 'Repetition Penalty',
      'hint_system_prompt': 'Enter instructions that will be added into all chats.',
      'hint_system_template': 'A template for AI indicating its role and instructions.',
      'button_save_settings': 'Save Settings',
      'message_settings_saved': 'Settings saved successfully!',
      'confirm_message_title': 'Confirm model change',
      'confirm_message_text':
          'If you change the model, your lorebooks will be completely rebuilt.\nThis will take some time—approximately 1 second per lorebook—though this duration may increase if the provider returns an error.\nAdditionally, if you are using a paid API, this process may incur costs. Continue?',
      'confirm_embeddings_enable':
          'You have enabled the embedding model. Lorebooks will be rebuilt.\nThis will take some time—approximately 1 second per lorebook—though it may take longer if the provider returns an error.\nAdditionally, if you are using a paid API, this may incur costs. Continue?',
      'confirm_embeddings_disable':
          'You are disabling the embedding model.\nLorebooks will not function until it is re-enabled.\nOnce re-enabled, all lorebooks will be rebuilt. Continue?',
      'confirm_embeddings_title': 'Changing embedding settings',
      'use_embeddings_label': 'Use embeddings',
      'model_name_hint': 'Enter model name',
      'to_models_list': 'Back to list',
      'to_model_manual': 'Enter manually',
      'models_loaded': 'I have loaded and connected the models. Now we can talk and listen!',
      'models_sys_requirements':
          'For voice input and text-to-speech message playback, your device must have at least 4 GB of RAM.',
      'models_download_btn_label': 'Download models (225 MB)',
      'models_connected': 'Connected',
      'tts_and_stt': 'Text-to-speech and voice input',
      'remove_models_title': 'Removing models',
      'remove_models_msg':
          'Are you sure you want to remove the voice synthesis and speech recognition models?',
      'loading_models_tts': 'Loading voice models',
      'extracting_models_tts': 'Extracting voice models',
      'loading_models_stt': 'Loading voice input',
      'extracting_models_stt': 'Extracting voice input',
      'select_model': 'Select a model',
      'not_models': 'No models found',
      'nothing_found': 'Nothing found',
      'search': 'Search...',

      // --- Экраны книг ---
      'lorebooks': 'Lorebooks',
      'lorebooks_title': 'Lorebooks',
      'no_lorebooks_message':
          'You don\'t have any lorebooks yet.\nTap the \'+\' in the top-right corner to create a new one.',
      'lorebook_form_title_create': 'Creation of a lorebook',
      'lorebook_form_title_edit': 'Editing the lorebook',
      'lorebook_name_label': 'The name of the lorebook',
      'lorebook_name_hint': '',
      'lorebook_about_label': 'Lorebook Description',
      'lorebook_about_hint': 'Describe the book',
      'loading_chronicles': 'Loading knowledge books...',
      'no_lorebook_entries':
          'This lorebook doesn\'t have any entries yet.\nTap the \'+\' in the top-right corner to create a new one.',
      'lorebook_entry_number': '#',
      'title_add_lorebook_entry': 'Adding an entry',
      'title_edit_lorebook_entry': 'Editing an entry',
      'lore_hint_title': '',
      'lore_hint_content': 'Description, facts, historical data, and information...',
      'lore_error_title_empty': 'Enter the knowledge book entry title',
      'lore_error_content_empty': 'Fill in the knowledge content',
      'lore_action_delete_entry': 'Delete entry',
      'lorebook_selection_title': 'Connecting Lorebooks',
      'no_lorebooks_warning':
          'No knowledge books have been created in the system yet.\nFirst, create a book in the Knowledge Book Manager.',
      'connected_lorebooks': 'Knowledge Bases',
      'lorebooks_count': 'Connected: {num} pcs.',
      'no_lorebooks_count': 'No connected books',

      // --- Окна ---
      'crop_avatar_title': 'Setting up an avatar',
      'replace_avatar': 'Replace',

      'export': 'Export',
      'import': 'Import',
      'export_ext': 'Card V2',
      'import_ext': 'PNG/JSON',
      'export_label': 'Character card',

      'api_provider': 'API Provider',
      'api_provider_add': 'Add',
      'provider_adding': 'Adding a provider',
      'provider_editing': 'Editing a provider',
      'provider_name_label': 'Name',
      'provider_name_hint': 'Anything you like, for your convenience',
      'provider_name_err': 'Please enter a name',
      'provider_url_label': 'API URL',
      'provider_url_hint': 'https://yourprovider.com/api/v1',
      'provider_url_err': 'Please enter an API URL',
      'provider_key_label': 'API Key',
      'provider_key_hint': 'sk-XXXXXXXXXXXXXXXXXXXXXXXXXXX',
      'provider_key_err': 'Please enter an API key',
      'provider_add_label': 'Additional parameters',
      'provider_add_hint': 'In JSON format',
      'provider_add_err': 'Invalid JSON',

      'lore_unavailable':
          'The embedding model is unavailable. Records are read-only. Please check your settings.',
      'vision_unavailable': 'The model for viewing images is unavailable',
      'chat_unavailable': 'The model for chat is unavailable. Check your settings',
      'recording_process': 'Voice recording in progress',
      'recording_start': 'Record message',
      'recording_stop': 'Finish recording',

      'voice_settings': 'Voice settings',
      'voice_lang': 'Voice language',
      'voice_ru': 'Russian',
      'voice_en': 'English',
      'voice_male': 'Male voices',
      'voice_female': 'Female voices',
      'voice_male_label': 'Male',
      'voice_female_label': 'Female',
      'voice_settings_hint': 'Select a voice',

      'remove_char_confirm_title': 'Deleting character',
      'remove_char_confirm_message': 'Are you sure you want to delete the character?',
      'remove_lore_confirm_title': 'Deleting Lorebook',
      'remove_lore_confirm_message': 'Are you sure you want to delete the Lorebook?',
      'remove_user_confirm_title': 'Deleting Profile',
      'remove_user_confirm_message': 'Are you sure you want to delete the profile?',
      'remove_lore_entry_confirm_title': 'Deleting entry',
      'remove_lore_entry_confirm_message': 'Are you sure you want to delete the entry?',
      'remove_provider_confirm_title': 'Removing provider',
      'remove_provider_confirm_message': 'Are you sure you want to remove the provider?',
      'remove_novel_confirm_title': 'Remove novel',
      'remove_novel_confirm_message': 'Are you sure you want to remove the novel?',
      'remove_novel_session_confirm_title': 'Delete save',
      'remove_novel_session_confirm_message': 'Are you sure you want to delete this save?',
    },
    'ru': {
      // --- Базовые сообщения ---
      'err_load_chats': 'Не удалось загрузить список чатов.',
      'err_load_chat': 'Не удалось загрузить чат.',
      'err_load_chat_history':
          'Не удалось загрузить историю. Был загружен последний чат с выбранным персонажем.',
      'err_load_characters': 'Не удалось загрузить список персонажей.',
      'err_load_character': 'Не удалось загрузить персонажа.',
      'err_export_character': 'При экспорте персонажа возникла ошибка.',
      'err_save_character': 'При сохранении персонажа возникла ошибка.',
      'err_remove_character': 'При удалении персонажа возникла ошибка.',
      'err_send_message': 'При отправке сообщения возникла ошибка.',
      'err_load_user_cards': 'При загрузке списка профилей возникла ошибка.',
      'err_save_user_card': 'Ошибка сохранения профиля.',
      'err_update_card': 'При обновлении карточки возникла ошибка.',
      'err_switch_message': 'При переключении сообщения возникла ошибка.',
      'err_edit_message': 'При редактировании сообщения возникла ошибка.',
      'err_save_message': 'При сохранении сообщения возникла ошибка.',
      'errRemoveMessage': 'При удалении сообщения возникла ошибка.',
      'err_save_summary': 'Ошибка при сохранении истории.',
      'err_load_settings': 'Ошибка при загрузке настроек.',
      'err_save_settings': 'Ошибка при сохранении настроек.',
      'err_delete_chat': 'При удалении чата возникла ошибка.',
      'err_save_lorebook': 'Ошибка сохранения книги знаний.',
      'err_delete_lorebook': 'Ошибка удаления книги знаний.',
      'err_load_lore_entries': 'Ошибка при загрузке записей.',
      'error_network': 'Ошибка сети. Проверьте подключение.',
      'err_regenerate': 'При перегенерации сообщения возникла ошибка',
      'err_recognize': 'При распознавании аудио произошла ошибка',
      'err_tts': 'Не удалось воспроизвести сообщение',
      'err_load_model': 'При загрузке моделей возникла ошибка',
      'err_load': 'При загрузке произошла ошибка',
      'err_save': 'При сохранении произошла ошибка',
      'err_remove': 'При удалении произошла ошибка',
      'err_create': 'Во время создания возникла ошибка',
      'err_export': 'При экспорте возникла ошибка.',
      'error_unknown': 'Произошла неизвестная ошибка.',
      'edit_text': 'Редактировать текст',
      'err_image': 'Не удалось распознать изображение, персонаж ответит только на текст.',
      'cancel': 'Отмена',
      'save': 'Сохранить',
      'delete': 'Удалить',
      'change': 'Изменить',
      'no': 'Нет',
      'yes': 'Да',
      'ok': 'Ok',
      'ready': 'Готово',
      'add': 'Добавить',
      'create_button': 'Создать',
      // --- Меню ---
      'my_chats': 'Мои чаты',
      'characters': 'Персонажи',
      'my_cards': 'Мои профили',
      'settings': 'Настройки',
      'politic_label': 'Политика конфиденциальности',
      // --- Экран чата ---
      'no_messages': 'Нет сообщений',
      'chat_title': 'Чат с персонажем',
      'new_chat_tooltip': 'Начать новый чат',
      'history_tooltip': 'Редактировать историю',
      'character_typing': 'Персонаж отвечает...',
      'transition_hint': 'Смена локации...',
      'character_named_thinking': '{name} думает...',
      'select_chat': 'Выберите чат',
      'change_role_button': 'Сменить роль',
      'select_role_button': 'Выбрать роль',
      'no_role': 'Без роли',
      'write_something': 'Напишите что-нибудь...',
      'select_role_text': 'Выберите роль',
      'no_roles_text': 'У вас еще нет созданных ролей.',
      'start_new_chat': 'Начать новый чат?',
      'confirm_new_chat': 'Вы действительно хотите начать новый чат с персонажем?',
      'delete_chat': 'Удалить текущий чат',
      'remove_message_title': 'Удалить сообщение?',
      'remove_message_alert':
          'Вы уверены, что хотите удалить сообщение?\nИстория переписки после этого сообщения так же будет удалена.',
      'empty_history': 'История пока пуста...',
      'history_subtitle':
          'Сжатая история ваших сообщений.\nВы можете скорректировать факты, исправить косяки ИИ или вписать новые детали лора.',
      'history_title': 'Итоги истории',
      'attach_image': 'Добавить арт',
      'chat_title_change': 'Название чата',
      //  --- Экран списка чатов ---
      'chats_list_title': 'Список чатов',
      'add_chat_button': '+',
      'no_chats':
          'У вас еще нет активных чатов.\nНажмите на \'+\' в верхнем правом углу, чтобы выбрать персонажа.',
      'no_last_message': 'Нет сообщений',
      'delete_chat_tooltip': 'Удалить чат.',
      'delete_chat_dialog_title': 'Удаление чата',
      'delete_chat_dialog_message':
          'Вы уверены, что хотите навсегда удалить чат?\nВся история переписки будет стёрта.',
      // --- Экран персонажей ---
      'characters_title': 'Выбор персонажа',
      'add_character_button': '+',
      'no_characters_message':
          'У вас пока нет персонажей.\nНажмите на \'+\'  в верхнем правом углу, чтобы создать нового.',
      'edit_prompts': 'Редактировать промпты персонажа',
      'chat': 'Общаться',

      // Экран создания новеллы
      'novel_form_title_create': 'Создать новеллу',
      'novel_form_title_edit': 'Редактировать новеллу',
      'novel_title_label': 'Название новеллы',
      'novel_title_hint': '',
      'novel_description_label': 'Описание',
      'novel_description_hint': 'Описание новеллы',
      'novel_scenario_label': 'Сценарий',
      'novel_scenario_hint': 'Глобальный сюжет: что происходит в мире и к чему стремятся персонажи',
      'novel_instructions_label': 'Инструкции',
      'novel_instructions_hint': 'Правила для ИИ',
      'expand_definition': 'Больше',
      'fold_definition': 'Свернуть',

      // Экран создания локации
      'location_form_title_create': 'Создать локацию',
      'location_form_title_edit': 'Редактировать локацию',
      'location_title_label': 'Название локации',
      'location_title_hint': '',
      'location_description_label': 'Описание',
      'location_description_hint': 'Описание локации',
      'location_greeting_label': 'Первое сообщение',
      'location_greeting_hint': 'Первое сообщение персонажа в этой локации',
      'location_pub_knowledge_label': 'Публичные знания',
      'location_pub_knowledge_hint':
          'Что другие участники новеллы знают об этой локации и персонаже на ней',
      'location_scenario_label': 'Сценарий',
      'location_scenario_hint': 'Сценарий для этой локации и персонажа на ней',
      'location_instructions_label': 'Инструкции',
      'location_instructions_hint': 'Правила для ИИ',
      'location_public_label': 'Публичная локация',
      'location_public_hint': 'Разговоры с персонажем в этой локации будут общедоступными.',
      'location_social_label': 'Общая локация',
      'location_social_hint': 'В эту локацию можно приглашать других персонажей.',
      'location_initial_label': 'Стартовая локация',
      'location_initial_hint': 'С этой локации начнется новелла.',
      'remove_location_confirm_title': 'Удаление локации',
      'remove_location_confirm_message': 'Вы действительно хотите удалить эту локацию?',
      'without_character': 'Без персонажа',
      'char_select_title': 'Выбор персонажа',
      'char_select_label': 'Персонаж',

      // --- Экран списка новелл ---
      'no_novels_message':
          'У вас пока нет новелл.\nНажмите \'+\' в верхнем правом углу, чтобы создать новую.',
      'locations': 'Локации',
      'novels': 'Новеллы',
      'no_locations_message':
          'В этой новелле пока нет локаций.\nНажмите \'+\' в верхнем правом углу, чтобы создать новую.',
      'locations_title': 'Локации в новелле «{novel}»',

      'novel_profile_info': 'Перед началом убедитесь, что выбрали профиль, изменить его будет нельзя.',
      'last_novel_sessions': 'Прошлые сессии',
      'select_profile_label': 'Выбрать профиль',
      'start_new_novel': 'Начать новую',
      'no_location_warning': 'В новеллу нужно добавить хотя бы одну локацию.',
      'remove_save': 'Удалить сохранение',
      'no_started_sessions': 'Нет начатых сессий',
      'dialog_history': 'История диалога',
      'can_move_with_char': 'Можно перейти вместе с персонажем',
      'location_menu_btn': 'Перейти',
      'location_back_menu_btn': 'Вернуться',
      'move_location_choice_title': 'Переход в {title}',
      'move_location_choice_label': 'Выберите как вы хотите перейти в локацию.',
      'move_solo': 'Перейти одному',
      'move_with_character': 'Вместе с персонажем',
      'novel_history_title': 'История диалога',
      'get_move_to_message': '[System note: {user} и {char} перешли в локацию {location}.]',
      'get_return_to_message':
          '[System note: {user} и {char} перешли в локацию {guest_location}.\n'
          'Summary of events there:\n{guest_summary}\n'
          '{user} и {char} вернулись в локацию {main_location}.]',
      'get_return_to_message_empty':
          '[System note: {user} и {char} ненадолго посетили {guest_location} и вернулись.]',

      // --- Экран создания персонажа ---
      'character_form_title_create': 'Создать Персонажа',
      'character_form_title_edit': 'Редактировать персонажа',
      'char_name_label': 'Имя персонажа',
      'char_name_hint': '',
      'image_label': 'Изображение',
      'char_title_label': 'Название персонажа',
      'char_title_hint': 'ИИ не видит это поле',
      'greeting_label': 'Стартовое приветствие (Greeting)',
      'greeting_hint': 'Реплика, с которой персонаж начнет чат',
      'appearance_label': 'Описание (Description)',
      'appearance_hint': 'Общее описание персонажа',
      'personality_label': 'Характер (Personality)',
      'personality_hint': 'Черты характера, манера речи, страхи',
      'scenario_label': 'Сценарий (Scenario)',
      'scenario_hint': 'Глобальный сюжет: что происходит и к чему стремятся персонажи',
      'prompt_label': 'Системные инструкции',
      'prompt_hint': 'Правила для ИИ',
      'notes_label': 'Заметки автора',
      'notes_hint': 'Поле для заметок и никак не влияет на персонажа.',
      'hidden_prompt_label': 'Скрытый промпт',
      'hidden_prompt_hint': 'Промпт который закрывается для пользователя для защиты от спойлеров.',
      'hidden_switch_title': 'Скрытый промпт',
      'hidden_switch_subtitle': 'Промпт скрыт для вас, чтобы не спойлерить секреты',
      'confirm_open_prompt_title': 'Внимание: спойлеры!',
      'confirm_open_prompt_label':
          'После прочтения секретного промпта сюжет может стать для вас неинтересным. Открыть?',
      'extra_btn': 'Дополнительно',
      'char_sprite_title': 'Спрайт персонажа',

      'delete_button': 'Удалить',
      'save_button': 'Сохранить изменения',
      'char_create_button': 'Создать персонажа',
      'validation_сhar_name': 'Введите имя',
      'validation_title': 'Введите название',
      'avatar_label': 'Аватар',
      'background_label': 'Фоновое изображение',
      'select_background': 'Выбрать фоновое изображение',

      // --- Экран списка профилей ---
      'user_cards_title': 'Мои Роли (Профили)',
      'add_user_card_button': '+',
      'no_user_cards_message':
          'У вас пока нет созданных профилей.\nНажмите \'+\' в верхнем правом углу, чтобы создать новый.',
      'default_status': 'По умолчанию',
      'additional_status': 'Дополнительная',

      // --- Форма профиля игрока ---
      'user_card_form_title_create': 'Создать Профиль',
      'user_card_form_title_edit': 'Редактировать Профиль',
      'card_name_label': 'Ваше Имя/Ник в этой роли',
      'card_name_hint': '',
      'card_title_label': 'Название карточки',
      'card_title_hint': 'ИИ не увидит это поле',
      'description_label': 'Описание вашего персонажа',
      'description_hint': 'Опишите себя (Внешность, лор, раса)',
      'default_switch_title': 'Использовать по умолчанию',
      'default_switch_subtitle': 'Эта роль будет автоматически выбираться для новых чатов',
      'card_create_button': 'Создать профиль',

      // --- Экран настроек ---
      'global_settings_title': 'Общие настройки ИИ',
      'section_ollama_tokenizer': 'Модель и токенизатор',
      'section_context_window': 'Размер контекстного окна',
      'section_sampling_params': 'Параметры сэмплинга',
      'section_system_prompt': 'Глобальные инструкции',
      'section_system_template': 'Системный шаблон',
      'label_main_model': 'Основная текстовая модель',
      'label_vision_model': 'Vision модель',
      'label_embedding_model': 'Embedding модель',
      'label_tokenizer': 'Локальный словарь токенизатора',
      'add_tokenizer': 'Добавить словарь',
      'replace_tokenizer_title': 'Замена словаря',
      'replace_tokenizer_msg': 'Словарь с таким именем уже существует. Заменить?',
      'label_provider': 'Провайдер',
      'label_context_limit': 'Лимит токенов контекста',
      'label_context_size': '{num} tokens',
      'label_temperature': 'Temperature',
      'label_min_p': 'Min P',
      'label_top_p': 'Top P',
      'label_repeat_penalty': 'Repetition Penalty',
      'hint_system_prompt': 'Введите инструкции, которые будут добавляться ко всем чатам.',
      'hint_system_template': 'Шаблон для ИИ с указанием его роли и инструкций.',
      'button_save_settings': 'Сохранить настройки',
      'message_settings_saved': 'Настройки успешно сохранены!',
      'confirm_message_title': 'Подтвердите смену модели',
      'confirm_message_text':
          'Если вы измените модель, ваши лорбуки будут полностью перестроены.\n Это займет некоторое время: ~1c на лорбук, но может быть увеличено, если провайдер выдаст ошибку.\n А также может потратить средства, если вы используете платное API. Продолжить?',
      'confirm_embeddings_enable':
          'Вы включили эмбеддинг модель. Лорбуки будут перестроены.\nЭто займет некоторое время: ~1c на лорбук, но может быть увеличено, если провайдер выдаст ошибку.\n А также может потратить средства, если вы используете платное API. Продолжить?',
      'confirm_embeddings_disable':
          'Вы выключаете эмбеддинг модель.\n Лорбуки работать не будут до повторного включения.\n После включения все лорбуки будут перестроены. Продолжить?',
      'confirm_embeddings_title': 'Изменение настроек эмбеддингов',
      'use_embeddings_label': 'Использовать эмбеддинги',
      'model_name_hint': 'Введите название модели',
      'to_models_list': 'Вернуться к списку',
      'to_model_manual': 'Ввести вручную',
      'models_loaded': 'Я загрузила и подключила модели. Теперь мы можем говорить и слушать!',
      'models_sys_requirements':
          'Для голосового ввода и озвучки сообщений у вашего устройства должно быть не менее 4ГБ оперативной памяти.',
      'models_download_btn_label': 'Скачать модели (225 MB)',
      'models_connected': 'Подключено',
      'tts_and_stt': 'Озвучка и головой ввод',
      'remove_models_title': 'Удаление моделей',
      'remove_models_msg': 'Вы действительно хотите удалить модели озвучки и распознавания голоса?',
      'loading_models_tts': 'Загрузка моделей озвучки',
      'extracting_models_tts': 'Распаковка моделей озвучки',
      'loading_models_stt': 'Загрузка моделей ввода',
      'extracting_models_stt': 'Распаковка моделей ввода',
      'select_model': 'Выберите модель',
      'not_models': 'Не найдено моделей',
      'nothing_found': 'Ничего не найдено',
      'search': 'Поиск...',

      // --- Экраны книг ---
      'lorebooks': 'Книги знаний',
      'lorebooks_title': 'Книги знаний',
      'no_lorebooks_message':
          'У вас пока нет книг знаний.\nНажмите \'+\' в верхнем правом углу, чтобы создать новую.',
      'lorebook_form_title_create': 'Создание книги знаний',
      'lorebook_form_title_edit': 'Редактирование книги знаний',
      'lorebook_name_label': 'Название книги знаний',
      'lorebook_name_hint': '',
      'lorebook_about_label': 'Описание книги',
      'lorebook_about_hint': 'Опишите книгу',
      'loading_chronicles': 'Загрузка книг знаний...',
      'no_lorebook_entries':
          'В этой книге еще нет записей.\nНажмите \'+\' в верхнем правом углу, чтобы создать новую.',
      'lorebook_entry_number': '#',
      'title_add_lorebook_entry': 'Добавление записи',
      'title_edit_lorebook_entry': 'Редактирование записи',
      'lore_hint_title': '',
      'lore_hint_content': 'Описание, факты, исторические справки и информация...',
      'lore_error_title_empty': 'Введите название записи',
      'lore_error_content_empty': 'Заполните контент записи',
      'lore_action_delete_entry': 'Удалить запись',
      'lorebook_selection_title': 'Подключение лорбуков',
      'no_lorebooks_warning':
          'В системе еще не создано ни одной книги знаний.\nСначала создайте книгу в разделе книг знаний.',
      'connected_lorebooks': 'Книги знаний',
      'lorebooks_count': 'Подключено: {num} шт.',
      'no_lorebooks_count': 'Нет подключенных книг',

      // --- Окна ---
      'crop_avatar_title': 'Настройка аватара',
      'replace_avatar': 'Заменить',

      'export': 'Экспорт',
      'import': 'Импорт',
      'export_ext': 'Card V2',
      'import_ext': 'PNG/JSON',
      'export_label': 'Карточка персонажа',

      'api_provider': 'Провайдер API',
      'api_provider_add': 'Добавить',
      'provider_adding': 'Добавление провайдера',
      'provider_editing': 'Изменение провайдера',
      'provider_name_label': 'Название',
      'provider_name_hint': 'Любое, для удобства',
      'provider_name_err': 'Введите название',
      'provider_url_label': 'Адрес API',
      'provider_url_hint': 'https://youprovider.com/api/v1',
      'provider_url_err': 'Введите адрес API',
      'provider_key_label': 'Ключ API',
      'provider_key_hint': 'sk-XXXXXXXXXXXXXXXXXXXXXXXXXXX',
      'provider_key_err': 'Введите ключ API',
      'provider_add_label': 'Дополнительные параметры',
      'provider_add_hint': 'В формате JSON',
      'provider_add_err': 'Невалидный JSON',

      'lore_unavailable':
          'Embedding-модель недоступна. Записи открыты только для чтения. Проверьте настройки.',
      'vision_unavailable': 'Модель для просмотра изображений недоступна',
      'chat_unavailable': 'Модель для чата недоступна. Проверьте настройки',
      'recording_process': 'Идет запись голоса',
      'recording_start': 'Записать сообщение',
      'recording_stop': 'Закончить запись',

      'voice_settings': 'Настройки голоса',
      'voice_lang': 'Язык озвучки',
      'voice_ru': 'Русский',
      'voice_en': 'Английский',
      'voice_male': 'Мужские голоса',
      'voice_female': 'Женские голоса',
      'voice_male_label': 'Мужские',
      'voice_female_label': 'Женские',
      'voice_settings_hint': 'Выбрать голос',

      // confirmations
      'remove_char_confirm_title': 'Удаление персонажа',
      'remove_char_confirm_message': 'Вы действительно хотите удалить персонажа?',
      'remove_lore_confirm_title': 'Удаление лорбука',
      'remove_lore_confirm_message': 'Вы действительно хотите удалить лорбук?',
      'remove_user_confirm_title': 'Удаление профиля',
      'remove_user_confirm_message': 'Вы действительно хотите удалить профиль?',
      'remove_lore_entry_confirm_title': 'Удаление записи',
      'remove_lore_entry_confirm_message': 'Вы действительно хотите удалить запись?',
      'remove_provider_confirm_title': 'Удаление провайдера',
      'remove_provider_confirm_message': 'Вы действительно хотите удалить провайдер?',
      'remove_novel_confirm_title': 'Удалить новеллу',
      'remove_novel_confirm_message': 'Вы действительно хотите удалить новеллу?',
      'remove_novel_session_confirm_title': 'Удалить сохранение',
      'remove_novel_session_confirm_message': 'Вы действительно хотите удалить это сохранение?',
    },
  };

  static const Map<String, List<String>> _localizedVoices = {
    'en': [
      'Sarah',
      'Lily',
      'Jessica',
      'Olivia',
      'Emily',
      'Alex',
      'James',
      'Robert',
      'Sam',
      'Daniel',
    ],
    'ru': [
      'Сара',
      'Лили',
      'Джессика',
      'Оливия',
      'Эмили',
      'Алекс',
      'Джеймс',
      'Роберт',
      'Сэм',
      'Дэниел',
    ],
  };

  List<String> get voices => _localizedVoices[locale.languageCode] ?? List.filled(10, empty);

  String contextSize(int tokens) {
    final template = _get('label_context_size');
    return template.replaceAll('{num}', tokens.toString());
  }

  String charThinking(String name) {
    final template = _get('character_named_thinking');
    return template.replaceAll('{name}', name);
  }

  String lorebookCount(int count) {
    final template = _get('lorebooks_count');
    return template.replaceAll('{num}', count.toString());
  }

  String locationsTitle(String novelName) {
    final template = _get('locations_title');
    return template.replaceFirst('{novel}', novelName);
  }

  String moveLocationChoiceTitle(String location) {
    final template = _get('move_location_choice_title');
    return template.replaceFirst('{title}', location);
  }

  String getMoveToMessage({required String user, required String char, required String location}) {
    final template = _get('get_move_to_message');
    return template
        .replaceFirst('{user}', user)
        .replaceFirst('{char}', char)
        .replaceFirst('{location}', location);
  }

  String getReturnToMessage({
    required String user,
    required String char,
    required String guestLocation,
    required String mainLocation,
    required String guestSummary,
  }) {
    final template = _get('get_return_to_message');
    return template
        .replaceAll('{user}', user)
        .replaceAll('{char}', char)
        .replaceFirst('{guest_location}', guestLocation)
        .replaceFirst('{guest_summary}', guestSummary)
        .replaceFirst('{main_location}', mainLocation);
  }

  String getReturnToMessageEmpty({
    required String user,
    required String char,
    required String location,
  }) {
    final template = _get('get_return_to_message_empty');
    return template
        .replaceFirst('{user}', user)
        .replaceFirst('{char}', char)
        .replaceFirst('{guest_location}', location);
  }

  ImportedFromAssetsCardData? getCharacter(String name) {
    return DefCharsData().data[locale.languageCode]?[name];
  }

  String _get(String key) =>
      _localizedValues[locale.languageCode]?[key] ?? _localizedValues['en']?[key] ?? key;

  String get empty => '';
  String get chatPlaceholder => _get('chat_placeholder');
  String get sendButton => _get('send_button');
  String get noMessages => _get('no_messages');
  String get errorNetwork => _get('error_network');
  String get errorEmptyMessage => _get('error_empty_message');
  String get errorTooLong => _get('error_too_long');
  String get typingIndicator => _get('typing_indicator');
  String get errorUnknown => _get('error_unknown');
  String get characterFormTitleCreate => _get('character_form_title_create');
  String get characterFormTitleEdit => _get('character_form_title_edit');
  String get avatarLabel => _get('avatar_label');
  String get imageLabel => _get('image_label');
  String get backgroundLabel => _get('background_label');
  String get selectBackground => _get('select_background');

  String get removeCharConfirmTitle => _get('remove_char_confirm_title');
  String get removeCharConfirmMessage => _get('remove_char_confirm_message');

  String get removeLoreConfirmTitle => _get('remove_lore_confirm_title');
  String get removeLoreConfirmMessage => _get('remove_lore_confirm_message');

  String get removeUserConfirmTitle => _get('remove_user_confirm_title');
  String get removeUserConfirmMessage => _get('remove_user_confirm_message');
  String get removeLoreEntryConfirmTitle => _get('remove_lore_entry_confirm_title');
  String get removeLoreEntryConfirmMessage => _get('remove_lore_entry_confirm_message');
  String get removeProviderConfirmTitle => _get('remove_provider_confirm_title');
  String get removeProviderConfirmMessage => _get('remove_provider_confirm_message');

  String get novelFormTitleCreate => _get('novel_form_title_create');
  String get novelFormTitleEdit => _get('novel_form_title_edit');
  String get novelTitleLabel => _get('novel_title_label');
  String get novelTitleHint => _get('novel_title_hint');
  String get novelDescriptionLabel => _get('novel_description_label');
  String get novelDescriptionHint => _get('novel_description_hint');
  String get novelScenarioLabel => _get('novel_scenario_label');
  String get novelScenarioHint => _get('novel_scenario_hint');
  String get novelInstructionsLabel => _get('novel_instructions_label');
  String get novelInstructionsHint => _get('novel_instructions_hint');
  String get removeNovelConfirmTitle => _get('remove_novel_confirm_title');
  String get removeNovelConfirmMessage => _get('remove_novel_confirm_message');
  String get removeNovelSessionConfirmTitle => _get('remove_novel_session_confirm_title');
  String get removeNovelSessionConfirmMessage => _get('remove_novel_session_confirm_message');
  String get expandDefinition => _get('expand_definition');
  String get foldDefinition => _get('fold_definition');

  String get locationFormTitleCreate => _get('location_form_title_create');
  String get locationFormTitleEdit => _get('location_form_title_edit');
  String get locationTitleLabel => _get('location_title_label');
  String get locationTitleHint => _get('location_title_hint');
  String get locationDescriptionLabel => _get('location_description_label');
  String get locationDescriptionHint => _get('location_description_hint');
  String get locationGreetingLabel => _get('location_greeting_label');
  String get locationGreetingHint => _get('location_greeting_hint');
  String get locationPubKnowledgeLabel => _get('location_pub_knowledge_label');
  String get locationPubKnowledgeHint => _get('location_pub_knowledge_hint');
  String get locationScenarioLabel => _get('location_scenario_label');
  String get locationScenarioHint => _get('location_scenario_hint');
  String get locationInstructionsLabel => _get('location_instructions_label');
  String get locationInstructionsHint => _get('location_instructions_hint');
  String get locationPublicLabel => _get('location_public_label');
  String get locationPublicHint => _get('location_public_hint');
  String get locationSocialLabel => _get('location_social_label');
  String get locationSocialHint => _get('location_social_hint');
  String get locationInitialLabel => _get('location_initial_label');
  String get locationInitialHint => _get('location_initial_hint');
  String get removeLocationConfirmTitle => _get('remove_location_confirm_title');
  String get removeLocationConfirmMessage => _get('remove_location_confirm_message');
  String get withoutCharacter => _get('without_character');
  String get charSelectTitle => _get('char_select_title');
  String get charSelectLabel => _get('char_select_label');

  String get noNovelsMessage => _get('no_novels_message');
  String get locations => _get('locations');
  String get novels => _get('novels');
  String get noLocationsMessage => _get('no_locations_message');
  String get novelProfileInfo => _get('novel_profile_info');
  String get lastNovelSessions => _get('last_novel_sessions');
  String get selectProfileLabel => _get('select_profile_label');
  String get startNewNovel => _get('start_new_novel');
  String get noLocationWarning => _get('no_location_warning');
  String get removeSave => _get('remove_save');
  String get noStartedSessions => _get('no_started_sessions');
  String get dialogHistory => _get('dialog_history');
  String get canMoveWithChar => _get('can_move_with_char');
  String get locationMenuBtn => _get('location_menu_btn');
  String get locationBackMenuBtn => _get('location_back_menu_btn');
  String get moveLocationChoiceLabel => _get('move_location_choice_label');
  String get moveSolo => _get('move_solo');
  String get moveWithCharacter => _get('move_with_character');
  String get novelHistoryTitle => _get('novel_history_title');

  String get charNameLabel => _get('char_name_label');
  String get charNameHint => _get('char_name_hint');
  String get charTitleLabel => _get('char_title_label');
  String get charTitleHint => _get('char_title_hint');
  String get greetingLabel => _get('greeting_label');
  String get greetingHint => _get('greeting_hint');
  String get appearanceLabel => _get('appearance_label');
  String get appearanceHint => _get('appearance_hint');
  String get personalityLabel => _get('personality_label');
  String get personalityHint => _get('personality_hint');
  String get scenarioLabel => _get('scenario_label');
  String get scenarioHint => _get('scenario_hint');
  String get promptLabel => _get('prompt_label');
  String get promptHint => _get('prompt_hint');
  String get notesLabel => _get('notes_label');
  String get notesHint => _get('notes_hint');
  String get hiddenPromptLabel => _get('hidden_prompt_label');
  String get hiddenPromptHint => _get('hidden_prompt_hint');
  String get hiddenSwitchTitle => _get('hidden_switch_title');
  String get hiddenSwitchSubtitle => _get('hidden_switch_subtitle');
  String get confirmOpenPromptTitle => _get('confirm_open_prompt_title');
  String get confirmOpenPromptLabel => _get('confirm_open_prompt_label');
  String get extraBtn => _get('extra_btn');
  String get charSpritesTitle => _get('char_sprite_title');

  String get deleteButton => _get('delete_button');
  String get saveButton => _get('save_button');
  String get charCreateButton => _get('char_create_button');
  String get userCardsTitle => _get('user_cards_title');
  String get addUserCardButton => _get('add_user_card_button');
  String get noUserCardsMessage => _get('no_user_cards_message');
  String get defaultStatus => _get('default_status');
  String get additionalStatus => _get('additional_status');
  String get userCardFormTitleCreate => _get('user_card_form_title_create');
  String get userCardFormTitleEdit => _get('user_card_form_title_edit');
  String get cardNameLabel => _get('card_name_label');
  String get cardNameHint => _get('card_name_hint');
  String get cardTitleLabel => _get('card_title_label');
  String get cardTitleHint => _get('card_title_hint');
  String get descriptionLabel => _get('description_label');
  String get descriptionHint => _get('description_hint');
  String get defaultSwitchTitle => _get('default_switch_title');
  String get defaultSwitchSubtitle => _get('default_switch_subtitle');
  String get cardCreateButton => _get('card_create_button');
  String get validationCharName => _get('validation_сhar_name');
  String get validationTitle => _get('validation_title');
  String get charactersTitle => _get('characters_title');
  String get addCharacterButton => _get('add_character_button');
  String get noCharactersMessage => _get('no_characters_message');
  String get editPrompts => _get('edit_prompts');
  String get chat => _get('chat');
  String get chatsListTitle => _get('chats_list_title');
  String get addChatButton => _get('add_chat_button');
  String get noChats => _get('no_chats');
  String get noLastMessage => _get('no_last_message');
  String get chatTitle => _get('chat_title');
  String get deleteChatTooltip => _get('delete_chat_tooltip');
  String get deleteChatDialogTitle => _get('delete_chat_dialog_title');
  String get deleteChatDialogMessage => _get('delete_chat_dialog_message');
  String get newChatTooltip => _get('new_chat_tooltip');
  String get historyTooltip => _get('history_tooltip');
  String get characterTyping => _get('character_typing');
  String get transitionHint => _get('transition_hint');
  String get selectChat => _get('select_chat');
  String get changeRoleButton => _get('change_role_button');
  String get selectRoleButton => _get('select_role_button');
  String get noRole => _get('no_role');
  String get writeSomething => _get('write_something');
  String get selectRoleText => _get('select_role_text');
  String get noRolesText => _get('no_roles_text');
  String get startNewChat => _get('start_new_chat');
  String get confirmNewChat => _get('confirm_new_chat');
  String get deleteChat => _get('delete_chat');
  String get editText => _get('edit_text');
  String get cancel => _get('cancel');
  String get save => _get('save');
  String get delete => _get('delete');
  String get change => _get('change');
  String get no => _get('no');
  String get yes => _get('yes');
  String get ok => _get('ok');
  String get ready => _get('ready');
  String get add => _get('add');
  String get myChats => _get('my_chats');
  String get characters => _get('characters');
  String get myCards => _get('my_cards');
  String get settings => _get('settings');
  String get politicLabel => _get('politic_label');
  String get removeMessageTitle => _get('remove_message_title');
  String get removeMessageAlert => _get('remove_message_alert');
  String get emptyHistory => _get('empty_history');
  String get historySubtitle => _get('history_subtitle');
  String get historyTitle => _get('history_title');
  String get attachImage => _get('attach_image');
  String get chatTitleChange => _get('chat_title_change');
  String get globalSettingsTitle => _get('global_settings_title');
  String get sectionOllamaTokenizer => _get('section_ollama_tokenizer');
  String get sectionContextWindow => _get('section_context_window');
  String get sectionSamplingParams => _get('section_sampling_params');
  String get sectionSystemPrompt => _get('section_system_prompt');
  String get sectionSystemTemplate => _get('section_system_template');
  String get labelMainModel => _get('label_main_model');
  String get labelVisionModel => _get('label_vision_model');
  String get labelEmbeddingModel => _get('label_embedding_model');
  String get labelTokenizer => _get('label_tokenizer');
  String get addTokenizer => _get('add_tokenizer');
  String get replaceTokenizerTitle => _get('replace_tokenizer_title');
  String get replaceTokenizerMsg => _get('replace_tokenizer_msg');
  String get labelProvider => _get('label_provider');
  String get labelContextLimit => _get('label_context_limit');
  String get labelTemperature => _get('label_temperature');
  String get labelMinP => _get('label_min_p');
  String get labelTopP => _get('label_top_p');
  String get labelRepeatPenalty => _get('label_repeat_penalty');
  String get hintSystemPrompt => _get('hint_system_prompt');
  String get hintSystemTemplate => _get('hint_system_template');
  String get buttonSettingsSaved => _get('button_save_settings');
  String get messageSettingsSaved => _get('message_settings_saved');
  String get confirmMessageTitle => _get('confirm_message_title');
  String get confirmMessageText => _get('confirm_message_text');
  String get confirmEmbeddingsEnable => _get('confirm_embeddings_enable');
  String get confirmEmbeddingsDisable => _get('confirm_embeddings_disable');
  String get confirmEmbeddingsTitle => _get('confirm_embeddings_title');
  String get useEmbeddingsLabel => _get('use_embeddings_label');
  String get modelNameHint => _get('model_name_hint');
  String get toModelsList => _get('to_models_list');
  String get toModelManual => _get('to_model_manual');
  String get modelsLoaded => _get('models_loaded');
  String get modelsSysRequirements => _get('models_sys_requirements');
  String get modelsDownloadBtnLabel => _get('models_download_btn_label');
  String get modelsConnected => _get('models_connected');
  String get ttsAndStt => _get('tts_and_stt');
  String get removeModelsTitle => _get('remove_models_title');
  String get removeModelsMsg => _get('remove_models_msg');

  String get loadingModelsTTS => _get('loading_models_tts');
  String get extractingModelsTTS => _get('extracting_models_tts');
  String get loadingModelsSTT => _get('loading_models_stt');
  String get extractingModelsSTT => _get('extracting_models_stt');

  String get cropAvatarTitle => _get('crop_avatar_title');
  String get replaceAvatar => _get('replace_avatar');
  String get lorebooks => _get('lorebooks');
  String get lorebooksTitle => _get('lorebooks_title');
  String get noLorebooksMessage => _get('no_lorebooks_message');
  String get lorebookFormTitleEdit => _get('lorebook_form_title_edit');
  String get lorebookFormTitleCreate => _get('lorebook_form_title_create');
  String get lorebookNameLabel => _get('lorebook_name_label');
  String get lorebookNameHint => _get('lorebook_name_hint');
  String get lorebookAboutLabel => _get('lorebook_about_label');
  String get lorebookAboutHint => _get('lorebook_about_hint');
  String get createButton => _get('create_button');
  String get loadingChronicles => _get('loading_chronicles');
  String get noLorebookEntries => _get('no_lorebook_entries');
  String get lorebookEntryNumber => _get('lorebook_entry_number');
  String get titleAddLorebookEntry => _get('title_add_lorebook_entry');
  String get titleEditLorebookEntry => _get('title_edit_lorebook_entry');
  String get loreHintTitle => _get('lore_hint_title');
  String get loreHintContent => _get('lore_hint_content');
  String get loreErrorTitleEmpty => _get('lore_error_title_empty');
  String get loreErrorContentEmpty => _get('lore_error_content_empty');
  String get loreActionDeleteEntry => _get('lore_action_delete_entry');
  String get lorebookSelectionTitle => _get('lorebook_selection_title');
  String get noLorebooksWarning => _get('no_lorebooks_warning');
  String get connectedLorebooks => _get('connected_lorebooks');
  String get noConnectedLorebooks => _get('no_lorebooks_count');

  String get export => _get('export');
  String get import => _get('import');
  String get exportExt => _get('export_ext');
  String get importExt => _get('import_ext');
  String get apiProvider => _get('api_provider');
  String get apiProviderAdd => _get('api_provider_add');
  String get providerAdding => _get('provider_adding');
  String get providerEditing => _get('provider_editing');
  String get providerNameLabel => _get('provider_name_label');
  String get providerNameHint => _get('provider_name_hint');
  String get providerNameErr => _get('provider_name_err');
  String get providerUrlLabel => _get('provider_url_label');
  String get providerUrlHint => _get('provider_url_hint');
  String get providerUrlErr => _get('provider_url_err');
  String get providerKeyLabel => _get('provider_key_label');
  String get providerKeyHint => _get('provider_key_hint');
  String get providerKeyErr => _get('provider_key_err');
  String get providerAddLabel => _get('provider_add_label');
  String get providerAddHint => _get('provider_add_hint');
  String get providerAddErr => _get('provider_add_err');
  String get exportLabel => _get('export_label');
  String get loreUnavailable => _get('lore_unavailable');
  String get visionUnavailable => _get('vision_unavailable');
  String get chatUnavailable => _get('chat_unavailable');
  String get recordingProcess => _get('recording_process');
  String get recordingStart => _get('recording_start');
  String get recordingStop => _get('recording_stop');
  String get voiceSettings => _get('voice_settings');
  String get voiceLang => _get('voice_lang');
  String get voiceRu => _get('voice_ru');
  String get voiceEn => _get('voice_en');
  String get voiceMale => _get('voice_male');
  String get voiceFemale => _get('voice_female');
  String get voiceMaleLabel => _get('voice_male_label');
  String get voiceFemaleLabel => _get('voice_female_label');
  String get voiceSettingsHint => _get('voice_settings_hint');
  String get selectModel => _get('select_model');
  String get notModels => _get('not_models');
  String get nothingFound => _get('nothing_found');
  String get search => _get('search');

  String getError(ErrType type, [Object? exception]) {
    switch (type) {
      case ErrType.loadChats:
        return _get('err_load_chats');
      case ErrType.loadChat:
        return _get('err_load_chat');
      case ErrType.loadChatHistory:
        return _get('err_load_chat_history');
      case ErrType.loadCharacters:
        return _get('err_load_characters');
      case ErrType.loadCharacter:
        return _get('err_load_character');
      case ErrType.exportCharacter:
        return _get('err_export_character');
      case ErrType.saveCharacter:
        return _get('err_save_character');
      case ErrType.removeCharacter:
        return _get('err_remove_character');
      case ErrType.sendMessage:
        return _get('err_send_message');
      case ErrType.loadUserCards:
        return _get('err_load_user_cards');
      case ErrType.saveUserCard:
        return _get('err_save_user_card');
      case ErrType.switchMessage:
        return _get('err_switch_message');
      case ErrType.updateCard:
        return _get('err_update_card');
      case ErrType.editMessage:
        return _get('err_edit_message');
      case ErrType.removeMessage:
        return _get('err_save_message');
      case ErrType.saveSummary:
        return _get('err_save_summary');
      case ErrType.loadSettings:
        return _get('err_load_settings');
      case ErrType.saveSettings:
        return _get('err_save_settings');
      case ErrType.deleteChat:
        return _get('err_delete_chat');
      case ErrType.saveLorebook:
        return _get('err_save_lorebook');
      case ErrType.deleteLorebook:
        return _get('err_delete_lorebook');
      case ErrType.loadLoreEntries:
        return _get('err_load_lore_entries');
      case ErrType.image:
        return _get('err_image');
      case ErrType.remove:
        return _get('err_remove');
      case ErrType.save:
        return _get('err_save');
      case ErrType.load:
        return _get('err_load');
      case ErrType.create:
        return _get('err_create');
      case ErrType.export:
        return _get('err_export');
      case ErrType.regenerate:
        return _get('err_regenerate');
      case ErrType.recognize:
        return _get('err_recognize');
      case ErrType.tts:
        return _get('err_tts');
      case ErrType.loadModel:
        return _get('err_load_model');
    }
  }
}

typedef GetLocalizedErrorMessage = String Function(ErrType err, Object exception);

enum ErrType {
  loadChats,
  loadChat,
  loadChatHistory,
  loadCharacters,
  loadCharacter,
  saveCharacter,
  removeCharacter,
  exportCharacter,
  sendMessage,
  loadUserCards,
  saveUserCard,
  switchMessage,
  updateCard,
  editMessage,
  removeMessage,
  saveSummary,
  loadSettings,
  saveSettings,
  deleteChat,
  saveLorebook,
  deleteLorebook,
  loadLoreEntries,
  image,
  load,
  remove,
  save,
  create,
  export,
  regenerate,
  recognize,
  tts,
  loadModel,
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalization> {
  const AppLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'ru'].contains(locale.languageCode);

  @override
  Future<AppLocalization> load(Locale locale) async {
    return AppLocalization(locale);
  }

  @override
  bool shouldReload(AppLocalizationDelegate old) => false;
}
