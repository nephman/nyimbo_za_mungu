// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'song.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Song _$SongFromJson(Map<String, dynamic> json) => Song(
      id: json['id'] as String,
      number: json['number'] as String,
      title_sw: json['title_sw'] as String,
      title_en: json['title_en'] as String,
      key: json['key'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      sections: (json['sections'] as List<dynamic>)
          .map((e) => Section.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SongToJson(Song instance) => <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'title_sw': instance.title_sw,
      'title_en': instance.title_en,
      'key': instance.key,
      'tags': instance.tags,
      'sections': instance.sections.map((e) => e.toJson()).toList(),
    };

Section _$SectionFromJson(Map<String, dynamic> json) => Section(
      label: json['label'] as String,
      type: $enumDecode(_$SectionTypeEnumMap, json['type']),
      lines: (json['lines'] as List<dynamic>)
          .map((e) => LyricLine.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SectionToJson(Section instance) => <String, dynamic>{
      'label': instance.label,
      'type': _$SectionTypeEnumMap[instance.type]!,
      'lines': instance.lines,
    };

const _$SectionTypeEnumMap = {
  SectionType.verse: 'verse',
  SectionType.chorus: 'chorus',
  SectionType.bridge: 'bridge',
  SectionType.tag: 'tag',
};

LyricLine _$LyricLineFromJson(Map<String, dynamic> json) => LyricLine(
      text: json['text'] as String,
    );

Map<String, dynamic> _$LyricLineToJson(LyricLine instance) => <String, dynamic>{
      'text': instance.text,
    };
