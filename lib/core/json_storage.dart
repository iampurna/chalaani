import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

class JsonStorage {
  static JsonStorage? _instance;
  late Directory _directory;
  bool _initialized = false;

  JsonStorage._();

  static Future<JsonStorage> getInstance() async {
    if (_instance == null) {
      _instance = JsonStorage._();
      await _instance!._init();
    }
    return _instance!;
  }

  Future<void> _init() async {
    if (_initialized) return;
    try {
      _directory = await getApplicationDocumentsDirectory();
      _initialized = true;
    } catch (e) {
      throw Exception('Failed to initialize storage: $e');
    }
  }

  Future<void> saveData(String key, Map<String, dynamic> data) async {
    try {
      final file = File('${_directory.path}/$key.json');
      await file.writeAsString(json.encode(data));
    } catch (e) {
      throw Exception('Failed to save data for key $key: $e');
    }
  }

  Future<void> saveList(String key, List<Map<String, dynamic>> data) async {
    try {
      final file = File('${_directory.path}/$key.json');
      await file.writeAsString(json.encode(data));
    } catch (e) {
      throw Exception('Failed to save list for key $key: $e');
    }
  }

  Future<Map<String, dynamic>?> getData(String key) async {
    try {
      final file = File('${_directory.path}/$key.json');
      if (await file.exists()) {
        final contents = await file.readAsString();
        return json.decode(contents) as Map<String, dynamic>;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to read data for key $key: $e');
    }
  }

  Future<List<Map<String, dynamic>>?> getList(String key) async {
    try {
      final file = File('${_directory.path}/$key.json');
      if (await file.exists()) {
        final contents = await file.readAsString();
        final decoded = json.decode(contents) as List;
        return decoded.cast<Map<String, dynamic>>();
      }
      return null;
    } catch (e) {
      throw Exception('Failed to read list for key $key: $e');
    }
  }

  Future<void> deleteData(String key) async {
    try {
      final file = File('${_directory.path}/$key.json');
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      throw Exception('Failed to delete data for key $key: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      final files = _directory.listSync();
      for (final file in files) {
        if (file is File && file.path.endsWith('.json')) {
          await file.delete();
        }
      }
    } catch (e) {
      throw Exception('Failed to clear all data: $e');
    }
  }
}
