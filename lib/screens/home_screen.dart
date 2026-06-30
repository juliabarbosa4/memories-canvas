import 'package:flutter/material.dart';
import '../models/memory.dart';
import '../services/storage_service.dart';
import 'add_memory_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService _storage = StorageService();
  List<Memory> _memories = [];

  @override
  void initState() {
    super.initState();
    _loadMemories();
  }

  Future<void> _loadMemories() async {
    final memories = await _storage.loadMemories();
    setState(() {
      _memories = memories;
    });
  }

  Future<void> _goToAddScreen() async {
    final newMemory = await Navigator.push<Memory>(
      context,
      MaterialPageRoute(builder: (_) => const AddMemoryScreen()),
    );
    if (newMemory != null) {
      setState(() {
        _memories.insert(0, newMemory);
      });
      await _storage.saveMemories(_memories);
    }
  }

  Future<void> _goToDetailScreen(Memory memory) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(memory: memory)),
    );
    if (deleted == true) {
      setState(() {
        _memories.removeWhere((m) => m.id == memory.id);
      });
      await _storage.saveMemories(_memories);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MemoriesCanvas'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: _memories.isEmpty ? _buildEmptyState() : _buildList(),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.photo_album_outlined, size: 80, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'Nenhuma memória registrada ainda.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          Text(
            'Comece a criar!',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _memories.length,
      itemBuilder: (context, index) {
        final memory = _memories[index];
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
            onTap: () => _goToDetailScreen(memory),
          ),
        );
      },
    );
  }
}