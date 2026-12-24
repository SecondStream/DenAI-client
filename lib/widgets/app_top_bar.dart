import 'package:den_ai/consts/consts.dart';
import 'package:den_ai/extensions/responsive_context.dart';
import 'package:flutter/material.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;
  final double maxWidth;
  final Color? backgroundColor;
  final double? elevation;
  final PreferredSizeWidget? bottom;
  final ShapeBorder? shape;

  const AppTopBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.automaticallyImplyLeading = true,
    this.maxWidth = UIConsts.workspaceWidth,
    this.backgroundColor,
    this.elevation,
    this.bottom,
    this.shape,
  });

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0),
  );

  @override
  Widget build(BuildContext context) {
    final parentRoute = ModalRoute.of(context);
    final canPop = parentRoute?.canPop ?? false;
    final hasDrawer = Scaffold.maybeOf(context)?.hasDrawer ?? false;
    final isDesktop = context.isDesktop;

    Widget? effectiveLeading = leading;
    if (effectiveLeading == null && automaticallyImplyLeading) {
      if (hasDrawer) {
        effectiveLeading = IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => Scaffold.of(context).openDrawer(),
        );
      } else if (canPop) {
        effectiveLeading = const BackButton();
      }
    }

    return AppBar(
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      backgroundColor: backgroundColor,
      elevation: elevation,
      bottom: bottom,
      shape: shape,
      title: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 16 : 6),
            child: Row(
              children: [
                if (effectiveLeading != null) ...[
                  effectiveLeading,
                  const SizedBox(width: 8),
                ],
                if (title != null)
                  Expanded(child: title!)
                else
                  const Spacer(),
                if (actions != null && actions!.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions!,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
