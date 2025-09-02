import 'package:json_annotation/json_annotation.dart';
part 'song.g.dart';

@JsonSerializable(explicitToJson: true)
class Song {
  final String id;
  final String number;    // e.g. "5"
  final String title_sw;  // Swahili title
  final String title_en;  // English title (small in detail)
  final String key;       // e.g. "C"
  final List<String> tags;
  final List<Section> sections;

  const Song({
    required this.id,
    required this.number,
    required this.title_sw,
    required this.title_en,
    required this.key,
    required this.tags,
    required this.sections,
  });

  factory Song.fromJson(Map<String, dynamic> json) => _$SongFromJson(json);
  Map<String, dynamic> toJson() => _$SongToJson(this);
}

@JsonSerializable()
class Section {
  final String label; // "Ubeti 1", "Kwaya"
  final SectionType type;
  final List<LyricLine> lines;

  const Section({required this.label, required this.type, required this.lines});
  factory Section.fromJson(Map<String, dynamic> json) => _$SectionFromJson(json);
  Map<String, dynamic> toJson() => _$SectionToJson(this);
}

@JsonSerializable()
class LyricLine {
  final String text; // chorded line with [C] style
  const LyricLine({required this.text});
  factory LyricLine.fromJson(Map<String, dynamic> json) => _$LyricLineFromJson(json);
  Map<String, dynamic> toJson() => _$LyricLineToJson(this);
}

enum SectionType { verse, chorus, bridge, tag }
