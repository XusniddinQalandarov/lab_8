import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../helpers/database_helper.dart';
import '../helpers/theme_provider.dart';

class NoteDetailScreen extends StatefulWidget {
  static const routeName = '/detail';
  @override
  _NoteDetailScreenState createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  final dbHelper = DatabaseHelper.instance;
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  Note? _existingNote;
  bool _isNewNote = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Task 8: Receive arguments
    final note = ModalRoute.of(context)!.settings.arguments as Note?;

    if (note != null) {
      _existingNote = note;
      _isNewNote = false;
      _titleController.text = _existingNote!.title;
      _contentController.text = _existingNote!.content;
    }
  }

  void _saveNote() async {
    String title = _titleController.text;
    String content = _contentController.text;

    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Title and content cannot be empty.')),
      );
      return;
    }

    if (_isNewNote) {
      // Task 5: Insert
      await dbHelper.insert(Note(title: title, content: content));
    } else {
      // Task 6: Update
      await dbHelper.update(Note(
        id: _existingNote!.id,
        title: title,
        content: content,
      ));
    }
    Navigator.pop(context); // Go back to the list
  }

  @override
  Widget build(BuildContext context) {
    // Apply font size from provider
    final double fontSize = Provider.of<ThemeProvider>(context).fontSize;
    final baseStyle = TextStyle(fontSize: fontSize);
    final titleStyle = TextStyle(fontSize: fontSize * 1.2, fontWeight: FontWeight.bold);


    return Scaffold(
      appBar: AppBar(
        title: Text(_isNewNote ? 'Add Note' : 'Edit Note'),
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveNote,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(labelText: 'Title'),
              textCapitalization: TextCapitalization.sentences,
              style: titleStyle,
            ),
            SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: InputDecoration(
                  labelText: 'Content',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: baseStyle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }
}