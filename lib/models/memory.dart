import 'dart:convert';
import 'dart:typed_data';

class Memory {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String imageBase64;

  Memory({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.imageBase64,
  });

  // Converte base64 para bytes (usado pelo Image.memory no Flutter web)
  Uint8List get imageBytes => base64Decode(imageBase64);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(),
      'imageBase64': imageBase64,
    };
  }

  factory Memory.fromMap(Map<String, dynamic> map) {
    return Memory(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      date: DateTime.parse(map['date']),
      imageBase64: map['imageBase64'] ?? '',
    );
  }

  static String encodeList(List<Memory> memories) {
    return jsonEncode(memories.map((m) => m.toMap()).toList());
  }

  static List<Memory> decodeList(String jsonString) {
    final List<dynamic> data = jsonDecode(jsonString);
    return data.map((item) => Memory.fromMap(item)).toList();
  }
}