import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final Widget? leading;
  const Header({
    super.key,
    required this.title,
    this.leading,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title,
      titleSpacing: 5,
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      leading: leading ??
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/'),
          ),
      titleTextStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
      elevation: 2,
    );
  }
}
