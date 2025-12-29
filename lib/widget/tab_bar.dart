import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomTab extends StatelessWidget {
  CustomTab({super.key});

  final List<Map<String, dynamic>> tabs = [
    {'icon': Icons.home, 'path': '/'},
    {'icon': Icons.qr_code, 'path': '/camera'},
    {'icon': Icons.history, 'path': '/third'},
  ];

  int _indexFromLocation(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    for (int i = 0; i < tabs.length; i++) {
      final tabPath = tabs[i]['path'] as String;

      /// root harus match exact
      if (tabPath == '/' && location == '/') {
        return i;
      }

      /// selain root → match prefix
      if (tabPath != '/' &&
          (location == tabPath || location.startsWith('$tabPath/'))) {
        return i;
      }
    }

    /// fallback aman
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final current = _indexFromLocation(context);

    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.blueAccent,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            color: Colors.black12,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(tabs.length, (index) {
          final tab = tabs[index];
          final isActive = index == current;

          /// ===== TOMBOL KAMERA (TENGAH) =====
          if (index == 1) {
            return Transform.translate(
              offset: const Offset(0, -25),
              child: GestureDetector(
                onTap: () => context.go(tab['path'] as String),
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.white,
                      width: 12.0,
                      strokeAlign: BorderSide.strokeAlignOutside,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.qr_code_scanner,
                    size: 50,
                    color: isActive ? Colors.blue : Colors.black,
                  ),
                ),
              ),
            );
          }

          /// ===== TAB NORMAL =====
          return Transform.translate(
            offset: const Offset(-15, 0),
            child: GestureDetector(
              onTap: () => context.go(tab['path'] as String),
              child: Icon(
                tab['icon'] as IconData,
                size: 40,
                color: isActive ? Colors.white : Colors.black,
              ),
            ),
          );
        }),
      ),
    );
  }
}
