import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nyimbo_za_mungu/common/app_menu.dart';
import 'package:nyimbo_za_mungu/common/strings.dart';
import '../../favorites/favorites_provider.dart';
import '../data/song_repository.dart';
import '../domain/song.dart';

final _repoProvider = Provider<SongRepository>((_) => SongRepository());

// Default font size 15
final _fontSizeProv = StateProvider<int>((_) => 17);

/// Riverpod-powered song provider (family by ID)
final songProvider = FutureProvider.family<Song?, String>((ref, songId) async {
  final repo = ref.read(_repoProvider);
  return repo.byId(songId);
});

class SongDetailPage extends ConsumerWidget {
  final String songId;
  const SongDetailPage({super.key, required this.songId});

  static const appBlue = Color(0xFF0069A6);
  static const lightAzure = Color(0xFFB3E5FC); // Light Azure
  static const darkControlsBg = Color(0xFF001B29); // Dark grey for controls row

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncSong = ref.watch(songProvider(songId));
    return asyncSong.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text("Erreur: $e")),
      ),
      data: (song) {
        if (song == null) {
          return const Scaffold(
            body: Center(child: Text('Wimbo haukupatikana.')),
          );
        }

        // Favourites state for this song
        final favIds = ref.watch(favoritesProvider);
        final isFav = favIds.contains(song.id);

        // Font size state
        final fontSize = ref.watch(_fontSizeProv);

        return Scaffold(
          appBar: AppBar(
            backgroundColor: appBlue,
            foregroundColor: Colors.white,
            systemOverlayStyle: SystemUiOverlayStyle.light,
            title: Text(
              '${song.number} ${song.title_sw}',
              style: const TextStyle(
                fontSize: 19, // ✅ fixed 19pt
                fontWeight: FontWeight.w500,
              ),
            ),
            actions: [
              IconButton(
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
                  ref.read(favoritesProvider.notifier).toggle(song.id);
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
              const AppOverflowMenu(iconColor: Colors.white),
            ],
          ),

          // -------- BODY --------
          body: Column(
            children: [
              // --- Compact Controls row ---
              Container(
                color: darkControlsBg,
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Retourner slightly pushed right
                    Row(
                      children: [
                        const SizedBox(width: 16),
                        FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: lightAzure,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            minimumSize: const Size(0, 28),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: Text(
                            S.detail.back,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    // Zoom controls, slightly pushed left
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Row(
                        children: [
                          Text(
                            S.detail.zoom,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _ZoomButton(
                                  icon: Icons.remove,
                                  onTap: () {
                                    final cur = ref.read(_fontSizeProv);
                                    ref.read(_fontSizeProv.notifier).state =
                                        (cur - 1).clamp(14, 30);
                                  },
                                ),
                                _ZoomDivider(),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    '$fontSize',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                _ZoomDivider(),
                                _ZoomButton(
                                  icon: Icons.add,
                                  onTap: () {
                                    final cur = ref.read(_fontSizeProv);
                                    ref.read(_fontSizeProv.notifier).state =
                                        (cur + 1).clamp(14, 30);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(height: 1, thickness: 1, color: Colors.black26),

              // --- Lyrics + Footer (inside Expanded) ---
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image:
                      const AssetImage('assets/images/bg_wood_light.jpg'),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.white.withOpacity(1),
                        BlendMode.srcOver,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      // Scrollable lyrics
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(12, 28, 12, 24),
                          // ✅ more top padding
                          itemCount: song.sections.length,
                          itemBuilder: (context, i) {
                            final sec = song.sections[i];
                            final isChorus = sec.type == SectionType.chorus;
                            final verseNumber = isChorus
                                ? null
                                : _visibleVerseIndex(song.sections, i);
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (i == 0)
                                // ✅ title above first section
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: 12, left: 34),
                                    // align with verse number col
                                    child: Text(
                                      '${song.number}. ${song.title_sw}',
                                      style: TextStyle(
                                        fontFamily: 'serif',
                                        fontSize: fontSize.toDouble() + 2,
                                        // ✅ 4 pts larger than lyrics
                                        fontWeight: FontWeight.bold,
                                      ),
                                      textAlign: TextAlign.left,
                                    ),
                                  ),
                                _SectionCard(
                                  verseNumber: verseNumber,
                                  lines: sec.lines.map((e) => e.text).toList(),
                                  fontSize: fontSize.toDouble(),
                                  italics: isChorus,
                                ),
                              ],
                            );
                          },
                        ),
                      ),

                      // Fixed footer
                      Padding(
                        padding:
                        const EdgeInsets.only(bottom: 6, top: 10),
                        child: SafeArea(
                          top: false,
                          child: Column(
                            children: [
                              Text(
                                S.list.footerDev,
                                style: const TextStyle(
                                  fontFamily: 'roboto',
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 6),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  int _visibleVerseIndex(List sections, int i) {
    var count = 0;
    for (var k = 0; k <= i; k++) {
      if (sections[k].type != SectionType.chorus) count++;
    }
    return count;
  }
}

/// 🔹 Compact Zoom button
class _ZoomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _ZoomButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        splashColor: Colors.white24,
        highlightColor: Colors.white10,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 4,
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}

/// 🔹 Divider inside zoom container
class _ZoomDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 28,
      color: Colors.white,
    );
  }
}

/// 🔹 Section card (Lyrics → serif font)
class _SectionCard extends StatelessWidget {
  final int? verseNumber;
  final List<String> lines;
  final double fontSize;
  final bool italics;
  const _SectionCard({
    required this.verseNumber,
    required this.lines,
    required this.fontSize,
    required this.italics,
  });

  static const double _numberColWidth = 34;

  @override
  Widget build(BuildContext context) {
    final bodyStyle = TextStyle(
      fontFamily: 'serif', // ✅ system serif for lyrics
      fontWeight: FontWeight.w500,
      height: 1.40,
      fontSize: fontSize,
      fontStyle: italics ? FontStyle.italic : FontStyle.normal,
    );
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            spreadRadius: -4,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.black.withOpacity(0.03)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (verseNumber != null)
              Row(
                children: [
                  SizedBox(
                    width: _numberColWidth,
                    child: _NumberBadge(number: verseNumber!),
                  ),
                ],
              ),
            for (var i = 0; i < lines.length; i++)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: _numberColWidth),
                  Expanded(
                    child: Text(lines[i], style: bodyStyle),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 Verse number badge
class _NumberBadge extends StatelessWidget {
  final int number;
  const _NumberBadge({required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: Color(0xFF0069A6),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        '$number',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
      ),
    );
  }
}

/// 🔹 Tiny inline translator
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
