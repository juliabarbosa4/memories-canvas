import 'dart:convert';
import 'dart:html' as html;
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/memory.dart';

class StorageService {
  static const String _storageKey = 'memories_data';
  final _uuid = const Uuid();

  Future<List<Memory>> loadMemories() async {
    try {
      final data = html.window.localStorage[_storageKey];
      if (data == null || data.isEmpty) return [];
      return Memory.decodeList(data);
    } catch (e) {
      return [];
    }
  }

  Future<void> saveMemories(List<Memory> memories) async {
    html.window.localStorage[_storageKey] = Memory.encodeList(memories);
  }

  Future<String> saveImage(XFile pickedImage) async {
    final bytes = await pickedImage.readAsBytes();
    return base64Encode(bytes);
  }

  String generateId() => _uuid.v4();
}