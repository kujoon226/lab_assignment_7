import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/note_model.dart';
import '../providers/note_provider.dart';

class AddNoteScreen extends StatefulWidget {
  final Note? note;

  const AddNoteScreen({super.key, this.note});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.note != null) {
      titleController.text = widget.note!.title;
      descriptionController.text = widget.note!.description;
    }
  }

  void saveNote() {
    if (titleController.text.isEmpty || descriptionController.text.isEmpty) {
      return;
    }

    final note = Note(
      id: widget.note?.id,
      title: titleController.text,
      description: descriptionController.text,
      date: widget.note?.date ?? DateTime.now(),
    );

    final provider = Provider.of<NoteProvider>(context, listen: false);

    if (widget.note == null) {
      provider.addNote(note);
    } else {
      provider.updateNote(note);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    bool editing = widget.note != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? 'Edit Note' : 'Add Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveNote,
              child: Text(editing ? 'Update Note' : 'Add Note'),
            ),
          ],
        ),
      ),
    );
  }
}