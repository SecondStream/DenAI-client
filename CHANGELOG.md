## Next release

## v1.1.0 (2026-12-25)

### Added

- Visual novel mode
- Image size optimization
- Deleting old avatar images
- Application workspace width limit
- Background animation on wide screens

### Fixed

- Vectors were not being deleted when lorebooks were deleted
- Incorrect condition in TokenCounterService, which caused freezes
- Fixed micro-stutters

## v1.0.7 (2026-12-07)

### Added

- Hidden prompt

## v1.0.6 (2026-11-30)

### Added

- Loading TTS and STT models from repositories
- Character save button in the app bar
- A title field for the character and the custom card
- Changing the chat title
- Adding Lynx if it is not in the database
- Prompts for Lynx are passed to it directly, rather than from a database.

### Fixed

- Overflow issues (in the UI) on the settings screen
- Phantom navigation bug during replace
- SafeArea

## v1.0.5 (2026-11-20)

### Added

- Android version of the application
- Deletion confirmation windows
- Converting images to PNG when exporting a card
- Statistics added
- Starting character Lynx
- Adding a tokenizer within the application

### Fixed

- Position of the attached image
- Incorrect list of vision models
- Links in messages won't open
- Display of default (non-existent) models in settings lists
- Loading indicator remains displayed indefinitely in settings

## v1.0.4 (2026-11-16)

### Added

- Option to manually enter the model name.
- Searching within the model selector
- An unknown provider state has been added.

### Fixed

- The summarization was lost.
- The `min_p` parameter has been temporarily removed (it does not work with many providers).

## v1.0.3 (2026-11-15)

### Added

- Error logging

## v1.0.2 (2026-11-13)

### Added

- TTS – text-to-speech for messages

### Fixed

- Breaking down the text before token counting to prevent freezing.
- Incorrect link to documentation
- Updating the name in placeholders when a user card or character is changed.

## v1.0.1 (2026-11-09)

### Added

- A field for author’s notes during character creation.
- The name of the user's default card is recorded as the author when a character is exported.
- Voice-to-text (STT) messaging

### Fixed

- Fixed the display of remote images in Markdown.
- Fixed incorrect chat error.