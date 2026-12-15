import 'package:den_ai/application/env.dart';
import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:den_ai/widgets/local_r_image.dart';
import 'package:flutter/material.dart';
import 'package:gpt_markdown/gpt_markdown.dart';
import 'package:path/path.dart' as p;
import 'package:url_launcher/url_launcher.dart';

class MessageBubble extends StatelessWidget {
  final MessagePosition position;
  final String message;

  const MessageBubble({super.key, required this.position, required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRight = position == MessagePosition.right;
    final size = MediaQuery.of(context).size;
    final wide = context.isWide;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isRight
            ? theme.colorScheme.surface.withValues(alpha: .95)
            : theme.cardColor.withValues(alpha: .95),
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(12),
          topRight: const Radius.circular(12),
          bottomLeft: Radius.circular(isRight ? 12 : 0),
          bottomRight: Radius.circular(isRight ? 0 : 12),
        ),
      ),
      constraints: BoxConstraints(
        minWidth: 200,
        maxWidth: size.width > 550
            ? (wide ? UIConsts.workspaceWidth - 160 : size.width - 160)
            : size.width - 40,
      ),
      child: GptMarkdown(
        message,
        useDollarSignsForLatex: true,
        style: TextStyle(color: isRight ? Colors.white70 : Colors.white, fontSize: 15, height: 1.4),
        inlineComponents: [
          ATagMd(),
          ImageMd(),
          StrikeMd(),
          BoldMd(),
          CustomItalicComponent(italicColor: isRight ? Colors.white38 : Colors.white54),
          UnderLineMd(),
          SourceTag(),
        ],
        imageBuilder: (context, imageUrl, width, height) => LocalRoundedImage(
          imagePath: imageUrl.startsWith('http') ? imageUrl : p.join(AppEnv.baseUrl, imageUrl),
          width: width,
          height: height,
        ),
        onLinkTap: (url, title) => launchUrl(Uri.parse(url)),
      ),
    );
  }
}

enum MessagePosition { left, right }

class CustomItalicComponent extends ItalicMd {
  final Color italicColor;

  CustomItalicComponent({required this.italicColor});

  @override
  RegExp get exp => RegExp(r"(?:(?<!\*)\*(?<!\s)(.+?)(?:(?<!\s)\*(?!\*)|$))", dotAll: true);

  @override
  InlineSpan span(BuildContext context, String text, final GptMarkdownConfig config) {
    final match = exp.firstMatch(text);
    final data = match?[1] ?? text.replaceAll('*', '');

    final conf = config.copyWith(
      style: (config.style ?? const TextStyle()).copyWith(
        fontStyle: FontStyle.italic,
        color: italicColor,
      ),
    );

    return TextSpan(text: data, style: conf.style);
  }
}
