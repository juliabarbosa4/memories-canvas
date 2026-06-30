import 'package:flutter/material.dart';
import '../models/memory.dart';

class MemoryCard extends StatelessWidget {
  final Memory memory;
  final VoidCallback onTap;

  const MemoryCard({
    super.key,
    required this.memory,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: memory.imageBase64.isNotEmpty
              ? Image.memory(
                  memory.imageBytes,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                )
              : const Icon(Icons.image, size: 60),
        ),
        title: Text(
          memory.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          '${memory.date.day.toString().padLeft(2, '0')}/'
          '${memory.date.month.toString().padLeft(2, '0')}/'
          '${memory.date.year}',
        ),
        onTap: onTap,
      ),
    );
  }
}