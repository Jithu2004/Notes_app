// lib/screens/note_list_screen.dart

import 'package:flutter/material.dart';
import '../models/note.dart';
import '../services/database_service.dart';
import 'note_detail_screen.dart';
import '../widgets/note_card.dart';

class NoteListScreen extends StatefulWidget {
  const NoteListScreen({Key? key}) : super(key: key);

  @override
  _NoteListScreenState createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  List<Note> _notes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchNotes();
  }

  Future<void> _fetchNotes() async {
    final notes = await DatabaseService().getNotes();
    setState(() {
      _notes = notes;
      _isLoading = false;
    });
  }

  void _onNoteChange() {
    _fetchNotes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notes'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _notes.isEmpty
          ? const Center(child: Text('No notes yet!'))
          : ListView.builder(
        itemCount: _notes.length,
        itemBuilder: (context, index) {
          final note = _notes[index];
          return NoteCard(
            note: note,
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NoteDetailScreen(note: note),
                ),
              );
              if (result == true) {
                _onNoteChange();
              }
            },
            onDelete: () async {
              await DatabaseService().deleteNote(note.id!);
              _onNoteChange();
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NoteDetailScreen(),
            ),
          );
          if (result == true) {
            _onNoteChange();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}