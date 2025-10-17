import 'package:flutter/material.dart';

class CAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;  // Optional title
  final List<Widget>? actions;  // Optional action buttons
  final Color? backgroundColor;  // Optional background
  final Widget? leading;  // Optional leading widget (e.g., custom back button)

  const CAppbar({
    super.key,
    this.title,
    this.actions,
    this.backgroundColor,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(  // Using built-in AppBar for simplicity; customize further if needed
      title: title != null
          ? Text(
              title!,
              style: const TextStyle(color: Colors.white),  // Custom text style
            )
          : null,
      actions: actions,
      backgroundColor: backgroundColor ?? Colors.transparent,  // Default transparent for gradients/glass
      elevation: 0,  // No shadow for modern look
      leading: leading,  // Overrides automatic icons if provided
      automaticallyImplyLeading: true,  // Shows drawer/back button automatically
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);  // Standard AppBar height
}