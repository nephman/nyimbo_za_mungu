import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:nyimbo_za_mungu/common/app_menu.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';

import '../../songs/data/song_repository.dart';
import '../../songs/domain/song.dart';
import '../../songs/presentation/song_detail_page.dart';
import '../favorites_provider.dart';

final _repoProvider = Provider<SongRepository>((_) => SongRepository());

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  static const appBlue = Color(0xFF0069A6);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(S.menu.favorites), // localized title
        backgroundColor: appBlue,
        foregroundColor: Colors.white,
        actions: const [
          AppOverflowMenu(iconColor: Colors.white),
        ],
      ),
      body: FutureBuilder<List<Song>>(
        future: ref.read(_repoProvider).all(),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final all = snap.data ?? const <Song>[];

          // keep only favourites, sorted by number
          final favSongs = all
              .where((s) => favIds.contains(s.id))
              .toList()
            ..sort((a, b) => int.parse(a.number).compareTo(int.parse(b.number)));

          if (favSongs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  '${S.favPage.emptyTitle}\n\n${S.favPage.emptyHint}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
            itemCount: favSongs.length,
            separatorBuilder: (_, __) => const SizedBox(height: 6),
            itemBuilder: (context, i) {
              final s = favSongs[i];
              return Container(
                decoration: BoxDecoration(
                  color: appBlue,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.black26, width: 1),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => SongDetailPage(songId: s.id),
                            ),
                          );
                        },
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
                    ),
                    IconButton(
                      tooltip: _t(
                        fr: 'Retirer des favoris',
                        en: 'Remove from favorites',
                        sw: 'Ondoa kwenye vipendwa',
                      ),
                      icon: const Icon(Icons.favorite, color: Colors.red),
                      onPressed: () {
                        ref.read(favoritesProvider.notifier).toggle(s.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_t(
                              fr: 'Retiré des favoris',
                              en: 'Removed from favorites',
                              sw: 'Imeondolewa kwenye vipendwa',
                            )),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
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
