import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // ✅ needed for SystemUiOverlayStyle
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nyimbo_za_mungu/common/app_menu.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';

import '../data/song_repository.dart';
import '../domain/song.dart';
import 'song_detail_page.dart';
import '../../favorites/favorites_provider.dart';

final repoProvider = Provider<SongRepository>((_) => SongRepository());
final queryProvider = StateProvider<String>((_) => '');

enum ViewMode { numbersOnly, list }
final viewModeProvider = StateProvider<ViewMode>((_) => ViewMode.list);

final songsProvider = FutureProvider.autoDispose<List<Song>>((ref) async {
  final repo = ref.read(repoProvider);
  final q = ref.watch(queryProvider);
  return q.isEmpty ? repo.all() : repo.search(q);
});

class SongListPage extends ConsumerWidget {
  const SongListPage({super.key});

  static const appBlue = Color(0xFF0069A6);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSongs = ref.watch(songsProvider);
    final mode = ref.watch(viewModeProvider);
    final favs = ref.watch(favoritesProvider); // favourites set (IDs)

    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBlue,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light, // ✅ makes status bar blue with white icons
        title: Text(S.list.title), // localized
        actions: const [
          AppOverflowMenu(iconColor: Colors.white), // shared menu
        ],
      ),

      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: TextField(
              decoration: InputDecoration(
                hintText: S.list.searchHint, // localized
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(0xFFE3F2FD),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) => ref.read(queryProvider.notifier).state = v,
            ),
          ),

          // View switcher
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: SegmentedButton<ViewMode>(
              segments: [
                ButtonSegment<ViewMode>(
                  value: ViewMode.list,
                  label: Text(S.list.modeList), // localized
                  icon: const Icon(Icons.view_list_rounded),
                ),
                ButtonSegment<ViewMode>(
                  value: ViewMode.numbersOnly,
                  label: Text(S.list.modeNumbers), // localized
                  icon: const Icon(Icons.grid_view_rounded),
                ),
              ],
              selected: {mode},
              onSelectionChanged: (s) =>
              ref.read(viewModeProvider.notifier).state = s.first,
              showSelectedIcon: false,
              style: ButtonStyle(
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                backgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.selected)) return Colors.green;
                  return const Color(0xFFF5F5F5);
                }),
                foregroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.selected)) return Colors.white;
                  return Colors.black;
                }),
                side: WidgetStateProperty.all(
                  const BorderSide(color: Colors.black12, width: 1),
                ),
                textStyle: WidgetStateProperty.all(
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),

          // Content
          Expanded(
            child: SafeArea(
              bottom: true,
              child: asyncSongs.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Erreur: $e'), // (optional) can be localized later
                ),
                data: (songs) {
                  if (songs.isEmpty) {
                    return const Center(child: Text('Aucun cantique trouvé.')); // (optional) localize later
                  }

                  final sorted = [...songs]
                    ..sort((a, b) => int.parse(a.number).compareTo(int.parse(b.number)));

                  if (mode == ViewMode.numbersOnly) {
                    // Grid of numbers
                    return Column(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                            child: GridView.builder(
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 5,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                                childAspectRatio: 1.7,
                              ),
                              itemCount: sorted.length,
                              itemBuilder: (_, i) {
                                final s = sorted[i];
                                return FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: appBlue,
                                    foregroundColor: Colors.white,
                                    textStyle: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => SongDetailPage(songId: s.id),
                                      ),
                                    );
                                  },
                                  child: Text(s.number),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6, top: 6),
                          child: Column(
                            children: [
                              Text(
                                S.list.footerDev, // localized footer
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      ],
                    );
                  }

                  // List (Numéro + Titre) — compact row + compact heart
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                          itemCount: sorted.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 4),
                          itemBuilder: (context, i) {
                            final s = sorted[i];
                            final isFav = favs.contains(s.id);

                            return GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => SongDetailPage(songId: s.id),
                                  ),
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0069A6),
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(color: Colors.black26, width: 1.0),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4, // compact vertical padding
                                ),
                                child: Row(
                                  children: [
                                    // Text
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 8),
                                        child: Text(
                                          '${s.number}  ${s.title_sw}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),

                                    // Compact heart
                                    IconButton(
                                      iconSize: 20,
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
                                      splashRadius: 18,
                                      tooltip: isFav
                                          ? _t(
                                        fr: 'Retirer des favoris',
                                        en: 'Remove from favorites',
                                        sw: 'Ondoa kwenye vipendwa',
                                      )
                                          : _t(
                                        fr: 'Ajouter aux favoris',
                                        en: 'Add to favorites',
                                        sw: 'Ongeza kwenye vipendwa',
                                      ),
                                      icon: Icon(
                                        isFav ? Icons.favorite : Icons.favorite_border,
                                        color: isFav ? Colors.red : Colors.white,
                                      ),
                                      onPressed: () {
                                        ref.read(favoritesProvider.notifier).toggle(s.id);
                                        final nowFav = !isFav;
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              nowFav
                                                  ? _t(
                                                fr: 'Ajouté aux favoris',
                                                en: 'Added to favorites',
                                                sw: 'Imeongezwa kwenye vipendwa',
                                              )
                                                  : _t(
                                                fr: 'Retiré des favoris',
                                                en: 'Removed from favorites',
                                                sw: 'Imeondolewa kwenye vipendwa',
                                              ),
                                            ),
                                            duration: const Duration(seconds: 1),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6, top: 7),
                        child: Column(
                          children: [
                            Text(
                              S.list.footerDev, // localized footer
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 5),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// tiny inline translator for short strings we haven't added to S yet
String _t({required String fr, required String en, required String sw}) {
  switch (S.lang) {
    case AppLang.en:
      return en;
    case AppLang.sw:
      return sw;
    case AppLang.fr:
    default:
      return fr;
  }
}
