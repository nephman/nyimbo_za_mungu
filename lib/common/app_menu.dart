import 'package:flutter/material.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';

// ✅ Correct paths
import '../features/favorites/presentation/favorites_page.dart';
import '../features/songs/presentation/about_page.dart';
import '../features/songs/presentation/support_page.dart';

enum _MenuAction { favorites, about, support }

class AppOverflowMenu extends StatelessWidget {
  final Color? iconColor;
  const AppOverflowMenu({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_MenuAction>(
      iconColor: iconColor,
      onSelected: (choice) {
        switch (choice) {
          case _MenuAction.favorites:
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const FavoritesPage()),
            );
            break;
          case _MenuAction.about:
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AboutPage()),
            );
            break;
          case _MenuAction.support:
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SupportPage()),
            );
            break;
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _MenuAction.favorites,
          child: Text(S.menu.favorites), // “Mes favoris” / “My Favorites” / “Vipendwa Vyangu”
        ),
        PopupMenuItem(
          value: _MenuAction.about,
          child: Text(S.menu.aboutCredits), // “À propos & Crédits” / “About & Credits”
        ),
        PopupMenuItem(
          value: _MenuAction.support,
          child: Text(S.menu.supportUs), // “Nous soutenir” / “Support Us” / “Tusaidie”
        ),
      ],
    );
  }
}
