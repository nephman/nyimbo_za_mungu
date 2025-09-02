import 'song_list_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // ⬅️ Riverpod
import 'package:nyimbo_za_mungu/common/strings.dart';
import 'package:nyimbo_za_mungu/common/theme_provider.dart'; // ⬅️ Theme provider

import 'about_page.dart';
import 'support_page.dart';
import '../../favorites/presentation/favorites_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // UI dropdown value (kept in sync with S.lang)
  String language = 'FR';

  @override
  void initState() {
    super.initState();
    // Ensure dropdown reflects current S.lang when the page first shows
    language = switch (S.lang) {
      AppLang.en => 'EN',
      AppLang.sw => 'SW',
      _ => 'FR',
    };
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ));

    // Uniform button size
    const double kBtnHeight = 52;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [cs.primary.withOpacity(0.10), cs.primary.withOpacity(0.02)],
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 1),

              // Centre card (logo + title + tagline)
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: cs.primaryContainer,
                        child: Icon(Icons.menu_book_rounded,
                            size: 40, color: cs.onPrimaryContainer),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        S.home.appName,
                        textAlign: TextAlign.center,
                        style:
                        Theme.of(context).textTheme.headlineSmall!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(S.home.tagline, textAlign: TextAlign.center),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // BUTTON 1 — Ouvrir le Recueil
              SizedBox(
                width: double.infinity,
                height: kBtnHeight,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w600),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  icon: const Icon(Icons.library_music_rounded, size: 24),
                  label: Text(S.home.openSongbook),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SongListPage()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),

              // BUTTON 2 — About
              SizedBox(
                width: double.infinity,
                height: kBtnHeight,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    backgroundColor: cs.surfaceContainerHighest,
                    foregroundColor: cs.onSurfaceVariant,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  icon: const Icon(Icons.info_outline_rounded, size: 22),
                  label: Text(S.home.aboutCredits),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const AboutPage()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),

              // BUTTON 3 — Favorites
              SizedBox(
                width: double.infinity,
                height: kBtnHeight,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    backgroundColor: cs.surfaceContainerHighest,
                    foregroundColor: cs.onSurfaceVariant,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  icon: const Icon(Icons.favorite_border_rounded, size: 22),
                  label: Text(S.home.favorites),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const FavoritesPage()),
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),

              // BUTTON 4 — Support
              SizedBox(
                width: double.infinity,
                height: kBtnHeight,
                child: FilledButton.tonalIcon(
                  style: FilledButton.styleFrom(
                    textStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    backgroundColor: cs.surfaceContainerHighest,
                    foregroundColor: cs.onSurfaceVariant,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28)),
                  ),
                  icon: const Icon(Icons.volunteer_activism_rounded, size: 22),
                  label: Text(S.home.supportUs),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SupportPage()),
                    );
                  },
                ),
              ),

              const Spacer(),

              // Footer: language + theme
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: language,
                      items: [
                        DropdownMenuItem(
                            value: 'FR', child: Text(S.home.languageFr)),
                        DropdownMenuItem(
                            value: 'EN', child: Text(S.home.languageEn)),
                        DropdownMenuItem(
                            value: 'SW', child: Text(S.home.languageSw)),
                      ],
                      onChanged: (v) {
                        setState(() {
                          language = v ?? 'FR';
                          if (language == 'FR') S.lang = AppLang.fr;
                          if (language == 'EN') S.lang = AppLang.en;
                          if (language == 'SW') S.lang = AppLang.sw;
                        });
                      },
                    ),
                  ),

                  // THEME TOGGLE (Riverpod)
                  Consumer(
                    builder: (context, ref, _) {
                      final mode = ref.watch(themeModeProvider);
                      final notifier = ref.read(themeModeProvider.notifier);

                      return IconButton(
                        tooltip: S.home.theme,
                        icon: Icon(
                          mode == ThemeMode.dark
                              ? Icons.dark_mode
                              : Icons.light_mode,
                        ),
                        onPressed: () {
                          notifier.state = mode == ThemeMode.light
                              ? ThemeMode.dark
                              : ThemeMode.light;
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
