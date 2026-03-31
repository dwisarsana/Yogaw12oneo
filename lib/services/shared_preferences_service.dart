import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/yoga_project_model.dart';

class SharedPreferencesService {
  static const String _keyYogaProjects = 'yoga_projects';
  static const String _keyLastProject = 'yoga_last_project';
  static const String _keyAppearanceMode = 'appearance_mode';
  static const String _keyAnimationMode = 'animation_mode';

  static Future<void> saveProject(YogaProject project) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await getProjects();
    projects.insert(0, project);
    final String encodedData = json.encode(projects.map((p) => p.toMap()).toList());
    await prefs.setString(_keyYogaProjects, encodedData);
    await prefs.setString(_keyLastProject, project.toJson());
  }

  static Future<List<YogaProject>> getProjects() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_keyYogaProjects);
    if (encodedData == null) return [];
    final List<dynamic> decodedData = json.decode(encodedData);
    return decodedData.map((item) => YogaProject.fromMap(item)).toList();
  }

  static Future<YogaProject?> getLastProject() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedData = prefs.getString(_keyLastProject);
    if (encodedData == null) return null;
    return YogaProject.fromJson(encodedData);
  }

  static Future<void> deleteProject(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final projects = await getProjects();
    projects.removeWhere((p) => p.id == id);
    final String encodedData = json.encode(projects.map((p) => p.toMap()).toList());
    await prefs.setString(_keyYogaProjects, encodedData);
  }

  static Future<void> saveAppearanceMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyAppearanceMode, mode);
  }

  static Future<String> getAppearanceMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAppearanceMode) ?? 'Zen Light';
  }

  static Future<void> saveAnimationMode(String mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyAnimationMode, mode);
  }

  static Future<String> getAnimationMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyAnimationMode) ?? 'Balanced';
  }

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
