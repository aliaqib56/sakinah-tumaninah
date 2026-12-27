import 'package:flutter/material.dart';

class LocalizedText {
  final String en;
  final String ur;
  final String ar;

  const LocalizedText({
    required this.en,
    required this.ur,
    required this.ar,
  });
}

class AdhkarItem {
  final String id;
  final LocalizedText title;
  final String arabic;
  final String transliteration;
  final LocalizedText meaning;
  final String reference;
  final int target;

  const AdhkarItem({
    required this.id,
    required this.title,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.reference,
    required this.target,
  });
}

class QariOption {
  final String id;
  final LocalizedText name;
  final String everyAyahFolder;

  const QariOption({
    required this.id,
    required this.name,
    required this.everyAyahFolder,
  });

  String ayahUrl(int surah, int ayah) {
    final s = surah.toString().padLeft(3, '0');
    final a = ayah.toString().padLeft(3, '0');
    return 'https://everyayah.com/data/$everyAyahFolder/$s$a.mp3';
  }
}

class RuqyahItem {
  final String id;
  final LocalizedText title;
  final String reference;
  final String arabic;
  final LocalizedText note;
  final int? surah;
  final List<int> ayahs;

  const RuqyahItem({
    required this.id,
    required this.title,
    required this.reference,
    required this.arabic,
    required this.note,
    this.surah,
    this.ayahs = const [],
  });
}

class ZikrPreset {
  final String id;
  final String arabic;
  final String transliteration;
  final LocalizedText meaning;
  final int defaultTarget;

  const ZikrPreset({
    required this.id,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.defaultTarget,
  });
}

class LatifahPoint {
  final String id;
  final LocalizedText title;
  final LocalizedText location;
  final LocalizedText guidance;
  final Color color;
  final double x; // 0..1 relative to chest map
  final double y; // 0..1 relative to chest map

  const LatifahPoint({
    required this.id,
    required this.title,
    required this.location,
    required this.guidance,
    required this.color,
    required this.x,
    required this.y,
  });
}

class CityPreset {
  final String name;
  final String country;
  final double lat;
  final double lng;
  final String defaultMethod;

  const CityPreset({
    required this.name,
    required this.country,
    required this.lat,
    required this.lng,
    required this.defaultMethod,
  });
}
