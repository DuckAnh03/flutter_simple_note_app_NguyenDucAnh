import 'package:flutter/material.dart';
import 'package:flutter_simple_note_app/models/note.dart';
import 'package:flutter_simple_note_app/providers/note_provider.dart';
import 'package:flutter_simple_note_app/screens/note_editor_screen.dart';
import 'package:flutter_simple_note_app/widgets/note_card.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Consumer<NoteProvider>(
          builder: (context, provider, child) {
            // Hiển thị thông báo nếu không có ghi chú nào
            if (provider.notes.isEmpty) {
              return const Center(
                child: Text("Chưa có ghi chú nào. Hãy nhấn + để thêm!"),
              );
            }

            return ListView.builder(
              itemCount: provider.notes.length,
              itemBuilder: (context, index) {
                final note = provider.notes[index];
                return NoteCard(note: note, onTap: () => _editNote(note));
              },
            );
          },
        ),
      ),
      // Thêm nút để tạo ghi chú mới
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addNewNote(),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _editNote(Note note) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditNoteScreen(note: note)),
    );
  }

  void _addNewNote() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const EditNoteScreen()),
    );
  }
}
