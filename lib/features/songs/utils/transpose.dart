class Transposer {
  static const sharp = ['C','C#','D','D#','E','F','F#','G','G#','A','A#','B'];
  static const flat  = ['C','Db','D','Eb','E','F','Gb','G','Ab','A','Bb','B'];

  static String _norm(String n) {
    const m = {'Db':'C#','Eb':'D#','Gb':'F#','Ab':'G#','Bb':'A#','E#':'F','B#':'C','Cb':'B','Fb':'E'};
    return m[n] ?? n;
  }

  static String _transposeRoot(String r, int s, {bool flats=false}) {
    final base = _norm(r);
    final i = sharp.indexOf(base);
    if (i < 0) return r;
    final idx = (i + s) % 12;
    final j = idx < 0 ? idx + 12 : idx;
    return flats ? flat[j] : sharp[j];
  }

  static String transposeChord(String chord, int s, {bool flats=false}) {
    final parts = chord.split('/');
    String fix(String token) {
      final m = RegExp(r'^([A-G](?:#|b)?)(.*)$').firstMatch(token);
      if (m == null) return token;
      return _transposeRoot(m.group(1)!, s, flats: flats) + m.group(2)!;
    }
    final main = fix(parts[0]);
    return parts.length == 2 ? '$main/${fix(parts[1])}' : main;
  }

  static String transposeLine(String line, int s, {bool flats=false}) {
    // Converts every [C]… token in a line
    return line.replaceAllMapped(RegExp(r'\[([^\]]+)\]'), (m) {
      return '[${transposeChord(m.group(1)!, s, flats: flats)}]';
    });
  }
}
