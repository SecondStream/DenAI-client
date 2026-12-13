import 'package:den_ai/application/env.dart';
import 'package:den_ai/models/models.dart';
import 'package:den_ai/widgets/cropped_avatar.dart';
import 'package:den_ai/widgets/persona_avatar.dart';
import 'package:flutter/material.dart';

class LocationCard extends StatelessWidget {
  final NovelLocation location;
  final Function(int id) onPressed;

  const LocationCard({super.key, required this.location, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final avatarUrl = location.getAvatar(AppEnv.baseUrl);
    final char = location.character;
    return Card(
      color: theme.cardColor,
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double cardWidth = constraints.maxWidth;

          return InkWell(
            onTap: () => onPressed(location.id),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  children: [
                    avatarUrl == null
                        ? Container(
                            width: cardWidth,
                            height: cardWidth,
                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                            child: Icon(Icons.person, size: 54, color: theme.hintColor),
                          )
                        : CroppedAvatar(
                            imageUrl: avatarUrl,
                            cropData: location.getCropData(),
                            size: cardWidth,
                            isCircle: false,
                          ),
                    if (char != null)
                      Positioned(
                        top: cardWidth - cardWidth / 3 - 5,
                        left: 5,
                        child: Container(
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(cardWidth / 6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.25),
                                blurRadius: 3,
                                spreadRadius: 3,
                                offset: const Offset(1, 1),
                              ),
                            ],
                            border: BoxBorder.all(
                              color: theme.hintColor.withValues(alpha: .1),
                              width: 1,
                            ),
                          ),
                          child: PersonaAvatar(char, size: cardWidth / 3),
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        location.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
