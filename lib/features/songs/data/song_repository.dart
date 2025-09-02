import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../domain/song.dart';

class SongRepository {
  List<Song>? _cache;

  Future<List<Song>> all() async {
    if (_cache != null) return _cache!;
    final raw = await rootBundle.loadString('assets/songs/nyimbo.sw.json');
    final list = (jsonDecode(raw) as List).map((e) => Song.fromJson(e)).toList();
    list.sort((a, b) => int.parse(a.number).compareTo(int.parse(b.number)));
    _cache = list;
    return list;
  }

  Future<List<Song>> search(String q) async {
    final s = q.trim().toLowerCase();
    final items = await all();
    if (s.isEmpty) return items;
    return items.where((song) =>
    song.number.startsWith(s) || song.title_sw.toLowerCase().contains(s)
    ).toList();
  }

  Future<Song?> byId(String id) async {
    final items = await all();
    try {
      return items.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}
