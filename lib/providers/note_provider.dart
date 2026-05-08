import 'package:flutter/foundation.dart';
import 'package:flutter_simple_note_app/database/db_helper.dart';
import 'package:flutter_simple_note_app/models/note.dart';

class NoteProvider extends ChangeNotifier {
  List<Note> _notes = [];
  List<Note> get notes => _notes;

  Future<void> loadNotes() async {
    _notes = await DatabaseHelper.instance.readAll();
    notifyListeners();
  }

  void addNote(Note note) async {
    await DatabaseHelper.instance.create(note);
    await loadNotes();
  }

  void updateNote(Note note) async {
    await DatabaseHelper.instance.update(note);
    await loadNotes();
  }

  Future<void> saveNote({
    int? id,
    required String title,
    required String content,
    DateTime? createdAt,
  }) async {
    // Logic kiểm tra dữ liệu rỗng
    if (title.isEmpty && content.isEmpty) return;

    if (id == null) {
      addNote(
        Note(
          title: title,
          content: content,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
    } else {
      updateNote(
        Note(
          id: id,
          title: title,
          content: content,
          createdAt: createdAt ?? DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      );
    }
  }

  void deleteNote(int id) async {
    await DatabaseHelper.instance.delete(id);
    await loadNotes();
  }
}
