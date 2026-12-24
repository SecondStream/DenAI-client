import 'package:den_ai/application/l10n.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/models/novel_location.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';

class LocationsMenuButton extends StatelessWidget {
  final List<NovelLocation> locations;
  final NovelLocation currentLocation;
  final void Function(NovelLocation target)? onLocationSelected;

  const LocationsMenuButton({
    super.key,
    required this.locations,
    required this.currentLocation,
    required this.onLocationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final loc = AppLocalization.of(context);
    final isDesktop = context.isDesktop;

    return MenuAnchor(
      alignmentOffset: Offset(0, 5),
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(colorScheme.surfaceContainerHigh),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        elevation: const WidgetStatePropertyAll(8),
        shadowColor: const WidgetStatePropertyAll(Colors.black54),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: colorScheme.outlineVariant.withValues(alpha: 0.25),
            ),
          ),
        ),
        padding: const WidgetStatePropertyAll(EdgeInsets.symmetric(vertical: 6)),
      ),
      menuChildren: locations.map((location) {
        final isCurrent = location.id == currentLocation.id;
        final hasCharacter = location.character != null;
        final canInvite = !hasCharacter && location.isSocial;

        return MenuItemButton(
          onPressed: isCurrent || onLocationSelected == null ? null : () => onLocationSelected?.call(location),
          style: MenuItemButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            minimumSize: const Size(240, 48),
          ),
          leadingIcon: PersonaAvatar(location, size: 30),
          trailingIcon: _buildTrailingIndicator(
            context,
            loc,
            isCurrent: isCurrent,
            location: location,
            canInvite: canInvite,
          ),
          child: Text(
            location.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
              color: isCurrent ? colorScheme.primary : colorScheme.onSurface,
            ),
          ),
        );
      }).toList(),
      builder: (context, controller, child) {
        return ElevatedButton.icon(
          onPressed: onLocationSelected != null ? () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          } : null,
          icon: const Icon(Icons.explore_outlined, size: 18),
          label: Text(loc.locationMenuBtn),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo.shade400,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: Size.zero,
            padding: EdgeInsets.all(9),
          ),
        );
      },
    );
  }

  Widget? _buildTrailingIndicator(
      BuildContext context, AppLocalization loc, {
        required bool isCurrent,
        required NovelLocation location,
        required bool canInvite,
      }) {
    final colorScheme = Theme.of(context).colorScheme;

    if (isCurrent) {
      return Icon(
        Icons.check_rounded,
        size: 18,
        color: colorScheme.primary,
      );
    }

    final char = location.character;
    if (char != null) {
      return Tooltip(
        message: char.name,
        child: PersonaAvatar(char, size: 24),
      );
    }

    if (canInvite) {
      return Tooltip(
        message: loc.canMoveWithChar,
        child: Icon(
          Icons.group_add_outlined,
          size: 18,
          color: colorScheme.primary.withValues(alpha: 0.85),
        ),
      );
    }

    return null;
  }
}