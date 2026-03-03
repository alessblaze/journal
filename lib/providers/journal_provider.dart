import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/journal_entry.dart';
import '../services/database_helper.dart';

class JournalProvider with ChangeNotifier {
  List<JournalEntry> _entries = [];
  bool _isLoading = true;

  List<JournalEntry> get entries => _entries;
  bool get isLoading => _isLoading;

  JournalProvider() {
    loadEntries();
  }

  Future<void> loadEntries() async {
    _isLoading = true;
    notifyListeners();

    _entries = await DatabaseHelper.instance.readAllEntries();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addEntry(String title, String content, {String? mood, String? imagePath}) async {
    final newEntry = JournalEntry(
      id: const Uuid().v4(),
      title: title,
      content: content,
      mood: mood,
      imagePath: imagePath,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    await DatabaseHelper.instance.create(newEntry);
    _entries.insert(0, newEntry); // Insert at the beginning for newest first
    notifyListeners();
  }

  Future<void> updateEntry(JournalEntry entry, String newTitle, String newContent, {String? mood, String? imagePath}) async {
    final updatedEntry = entry.copyWith(
      title: newTitle,
      content: newContent,
      mood: mood,
      imagePath: imagePath,
      updatedAt: DateTime.now(),
    );

    await DatabaseHelper.instance.update(updatedEntry);
    
    final index = _entries.indexWhere((e) => e.id == entry.id);
    if (index != -1) {
      _entries[index] = updatedEntry;
      notifyListeners();
    }
  }

  Future<void> deleteEntry(String id) async {
    await DatabaseHelper.instance.delete(id);
    _entries.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
