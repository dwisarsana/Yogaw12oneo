import 'dart:convert';

class YogaProject {
  final String id;
  final String name;
  final String style;
  final String flooring;
  final String naturalElement;
  final String lighting;
  final String decor;
  final double calmIntensity;
  final double warmthLevel;
  final double minimalismLevel;
  final String? imagePath; // Mock image path or placeholder
  final DateTime createdAt;
  final int calmScore;
  final int energyBalance;
  final int visualHarmony;
  final int spaceSerenity;

  YogaProject({
    required this.id,
    required this.name,
    required this.style,
    required this.flooring,
    required this.naturalElement,
    required this.lighting,
    required this.decor,
    required this.calmIntensity,
    required this.warmthLevel,
    required this.minimalismLevel,
    this.imagePath,
    required this.createdAt,
    required this.calmScore,
    required this.energyBalance,
    required this.visualHarmony,
    required this.spaceSerenity,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'style': style,
      'flooring': flooring,
      'naturalElement': naturalElement,
      'lighting': lighting,
      'decor': decor,
      'calmIntensity': calmIntensity,
      'warmthLevel': warmthLevel,
      'minimalismLevel': minimalismLevel,
      'imagePath': imagePath,
      'createdAt': createdAt.toIso8601String(),
      'calmScore': calmScore,
      'energyBalance': energyBalance,
      'visualHarmony': visualHarmony,
      'spaceSerenity': spaceSerenity,
    };
  }

  factory YogaProject.fromMap(Map<String, dynamic> map) {
    return YogaProject(
      id: map['id'],
      name: map['name'],
      style: map['style'],
      flooring: map['flooring'],
      naturalElement: map['naturalElement'],
      lighting: map['lighting'],
      decor: map['decor'],
      calmIntensity: map['calmIntensity'],
      warmthLevel: map['warmthLevel'],
      minimalismLevel: map['minimalismLevel'],
      imagePath: map['imagePath'],
      createdAt: DateTime.parse(map['createdAt']),
      calmScore: map['calmScore'],
      energyBalance: map['energyBalance'],
      visualHarmony: map['visualHarmony'],
      spaceSerenity: map['spaceSerenity'],
    );
  }

  String toJson() => json.encode(toMap());

  factory YogaProject.fromJson(String source) => YogaProject.fromMap(json.decode(source));
}
