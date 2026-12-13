import 'package:den_ai/application/env.dart';
import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/models/char.dart';
import 'package:den_ai/widgets/cropped_avatar.dart';
import 'package:flutter/material.dart';

sealed class CharacterPickerResult {
  const CharacterPickerResult();
}

class CharacterSelectedResult extends CharacterPickerResult {
  final CharPreview? character;
  const CharacterSelectedResult(this.character);
}

class CharacterPickerCanceled extends CharacterPickerResult {
  const CharacterPickerCanceled();
}

class CharacterPickerSheet extends StatefulWidget {
  final List<CharPreview> characters;
  final CharPreview? currentCharacter;
  final Map<int, String> usedCharacters;
  final bool allowEmpty;

  const CharacterPickerSheet({
    super.key,
    required this.characters,
    this.currentCharacter,
    this.usedCharacters = const {},
    this.allowEmpty = true,
  });

  static Future<CharacterPickerResult> show(
      BuildContext context, {
        required List<CharPreview> characters,
        CharPreview? currentCharacter,
        Map<int, String> usedCharacters = const {},
        bool allowEmpty = true,
      }) async {
    final theme = Theme.of(context);
    final isDesktop = context.isDesktop;

    if (isDesktop) {
      final result = await showDialog<CharacterPickerResult>(
        context: context,
        builder: (context) => Dialog(
          backgroundColor: theme.scaffoldBackgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 740, maxHeight: 680),
            child: CharacterPickerSheet(
              characters: characters,
              currentCharacter: currentCharacter,
              usedCharacters: usedCharacters,
              allowEmpty: allowEmpty,
            ),
          ),
        ),
      );
      return result ?? const CharacterPickerCanceled();
    } else {
      final result = await showModalBottomSheet<CharacterPickerResult>(
        context: context,
        isScrollControlled: true,
        backgroundColor: theme.scaffoldBackgroundColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) => DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.45,
          maxChildSize: 0.92,
          expand: false,
          builder: (context, scrollController) => CharacterPickerSheet(
            characters: characters,
            currentCharacter: currentCharacter,
            usedCharacters: usedCharacters,
            allowEmpty: allowEmpty,
          ),
        ),
      );
      return result ?? const CharacterPickerCanceled();
    }
  }

  @override
  State<CharacterPickerSheet> createState() => _CharacterPickerSheetState();
}

class _CharacterPickerSheetState extends State<CharacterPickerSheet> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CharPreview> get _filteredCharacters {
    final q = _query.trim().toLowerCase();
    final list = q.isEmpty
        ? List<CharPreview>.of(widget.characters)
        : widget.characters
        .where((c) => c.titleName.toLowerCase().contains(q))
        .toList();

    list.sort((a, b) {
      final aCurrent = a.id == widget.currentCharacter?.id ? 0 : 1;
      final bCurrent = b.id == widget.currentCharacter?.id ? 0 : 1;
      if (aCurrent != bCurrent) return aCurrent.compareTo(bCurrent);

      final aUsed = widget.usedCharacters.containsKey(a.id) ? 1 : 0;
      final bUsed = widget.usedCharacters.containsKey(b.id) ? 1 : 0;
      return aUsed.compareTo(bUsed);
    });

    return list;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final items = _filteredCharacters;
    final loc = AppLocalization.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
          child: Row(
            children: [
              Text(
                loc.charSelectTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () =>
                    Navigator.of(context).pop(const CharacterPickerCanceled()),
              ),
            ],
          ),
        ),
        if (widget.characters.length > 5)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: loc.search,
                prefixIcon: const Icon(Icons.search, size: 20),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                )
                    : null,
                isDense: true,
                filled: true,
                fillColor: theme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount =
              (constraints.maxWidth / 145).floor().clamp(2, 5);

              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.78,
                ),
                itemCount: items.length + (widget.allowEmpty ? 1 : 0),
                itemBuilder: (context, index) {
                  if (widget.allowEmpty && index == 0) {
                    return _EmptyCharacterGridCard(
                      isSelected: widget.currentCharacter == null,
                      onTap: () => Navigator.of(context)
                          .pop(const CharacterSelectedResult(null)),
                    );
                  }

                  final char = items[widget.allowEmpty ? index - 1 : index];
                  final isSelected = char.id == widget.currentCharacter?.id;
                  final occupiedLocation = widget.usedCharacters[char.id];

                  return _CharacterGridCard(
                    character: char,
                    isSelected: isSelected,
                    occupiedLocation: occupiedLocation,
                    onTap: occupiedLocation != null
                        ? null
                        : () => Navigator.of(context)
                        .pop(CharacterSelectedResult(char)),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CharacterGridCard extends StatelessWidget {
  final CharPreview character;
  final bool isSelected;
  final String? occupiedLocation;
  final VoidCallback? onTap;

  const _CharacterGridCard({
    required this.character,
    required this.isSelected,
    this.occupiedLocation,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDisabled = occupiedLocation != null;
    final avatarUrl = character.getAvatar(AppEnv.baseUrl);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.5)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
          width: isSelected ? 2.0 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) {
                  final size = box.maxWidth;
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Opacity(
                        opacity: isDisabled ? 0.4 : 1.0,
                        child: avatarUrl == null
                            ? Container(
                          color: theme.colorScheme.primary
                              .withValues(alpha: 0.12),
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: theme.hintColor,
                          ),
                        )
                            : CroppedAvatar(
                          imageUrl: avatarUrl,
                          cropData: character.getCropData(),
                          size: size,
                          isCircle: false,
                        ),
                      ),
                      if (isSelected)
                        Positioned(
                          top: 6,
                          right: 6,
                          child: Container(
                            decoration: BoxDecoration(
                              color: theme.scaffoldBackgroundColor,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check_circle,
                              color: theme.colorScheme.primary,
                              size: 22,
                            ),
                          ),
                        ),
                      if (occupiedLocation != null)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            color: theme.scaffoldBackgroundColor
                                .withValues(alpha: 0.85),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  size: 12,
                                  color: theme.colorScheme.secondary,
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    occupiedLocation!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: theme.colorScheme.onSurface,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Opacity(
                opacity: isDisabled ? 0.5 : 1.0,
                child: Text(
                  character.titleName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyCharacterGridCard extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;

  const _EmptyCharacterGridCard({
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final loc = AppLocalization.of(context);

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isSelected
              ? theme.colorScheme.primary.withValues(alpha: 0.5)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.25),
          width: isSelected ? 2.0 : 1.0,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    color: theme.colorScheme.surface,
                    child: Icon(
                      Icons.person_off_outlined,
                      size: 36,
                      color: theme.hintColor,
                    ),
                  ),
                  if (isSelected)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.scaffoldBackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_circle,
                          color: theme.colorScheme.primary,
                          size: 22,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text(
                loc.withoutCharacter,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.hintColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
