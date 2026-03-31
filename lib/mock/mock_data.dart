import 'package:flutter/cupertino.dart';
import '../models/yoga_project_model.dart';

class YogaColors {
  static const Color softSand = Color(0xFFF5F2EC);
  static const Color warmLinen = Color(0xFFEFEAE2);
  static const Color sageGreen = Color(0xFF9CAF9A);
  static const Color calmBlue = Color(0xFFAFC7D9);
  static const Color earthClay = Color(0xFFC2A58A);
  static const Color deepCharcoal = Color(0xFF3A3A3C);

  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [softSand, warmLinen],
  );
}

class YogaStyles {
  static const List<String> styles = [
    'Minimalist Zen',
    'Bohemian',
    'Luxury Wellness',
    'Nature-Inspired',
    'Japanese Tatami',
    'Modern Calm',
    'Spiritual Ambient',
    'Outdoor-Inspired',
  ];

  static const List<String> floorings = [
    'Wooden Floor',
    'Tatami Mat',
    'Bamboo Flooring',
    'Yoga Mat Layout',
  ];

  static const List<String> naturalElements = [
    'Indoor Plants',
    'Stones',
    'Water Elements',
    'Bamboo Decor',
  ];

  static const List<String> lightings = [
    'Natural Sunlight',
    'Candle Light',
    'Warm Ambient',
    'Soft Diffused',
  ];

  static const List<String> decors = [
    'Yoga Mats',
    'Cushions',
    'Incense Setup',
    'Meditation Altar',
  ];
}

final List<YogaProject> mockHistory = [
  YogaProject(
    id: '1',
    name: 'Zen Morning',
    style: 'Minimalist Zen',
    flooring: 'Wooden Floor',
    naturalElement: 'Indoor Plants',
    lighting: 'Natural Sunlight',
    decor: 'Yoga Mats',
    calmIntensity: 0.8,
    warmthLevel: 0.6,
    minimalismLevel: 0.9,
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
    calmScore: 92,
    energyBalance: 88,
    visualHarmony: 95,
    spaceSerenity: 90,
  ),
  YogaProject(
    id: '2',
    name: 'Sunset Calm',
    style: 'Japanese Tatami',
    flooring: 'Tatami Mat',
    naturalElement: 'Bamboo Decor',
    lighting: 'Warm Ambient',
    decor: 'Meditation Altar',
    calmIntensity: 0.9,
    warmthLevel: 0.8,
    minimalismLevel: 0.7,
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
    calmScore: 88,
    energyBalance: 92,
    visualHarmony: 85,
    spaceSerenity: 94,
  ),
];
