import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../helpers/database_helper.dart';
import '../helpers/theme_provider.dart';
import 'note_detail_screen.dart';
import 'settings_screen.dart';

class NoteListScreen extends StatefulWidget {
  @override
  _NoteListScreenState createState() => _NoteListScreenState();
}

class _NoteListScreenState extends State<NoteListScreen> {
  final dbHelper = DatabaseHelper.instance;
  late Future<List<Note>> _notes;

  @override
  void initState() {
    super.initState();
    _refreshNoteList();
  }

  void _refreshNoteList() {
    setState(() {
      _notes = dbHelper.queryAllNotes();
    });
  }

  // Task 6: Delete with confirmation
  void _deleteNote(int id) async {
    bool? confirmed = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Note?"),
        content: Text("Are you sure you want to delete this note?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text("Delete"),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await dbHelper.delete(id);
      _refreshNoteList();
    }
  }

  // Task 8: Navigate to detail screen
  void _navigateToDetail(Note? note) async {
    await Navigator.pushNamed(
      context,
      NoteDetailScreen.routeName,
      arguments: note,
    );
    _refreshNoteList(); // Refresh list after returning
  }

  @override
  Widget build(BuildContext context) {
    // Read font size from provider for list items
    final double fontSize = Provider.of<ThemeProvider>(context).fontSize;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Notes (SQLite)'),
        actions: [
          // Task 10: Button to settings (SharedPreferences)
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, SettingsScreen.routeName),
          ),
        ],
      ),
      body: FutureBuilder<List<Note>>(
        future: _notes,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No notes yet. Tap "+" to add one!',
                style: TextStyle(fontSize: fontSize),
              ),
            );
          }
          // Task 7: Scrollable List
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final note = snapshot.data![index];
              return Card(
                margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  title: Text(
                    note.title,
                    style: TextStyle(fontSize: fontSize * 1.1, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    note.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: fontSize * 0.9),
                  ),
                  onTap: () => _navigateToDetail(note), // Task 8: Edit
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red[300]),
                    onPressed: () => _deleteNote(note.id!), // Task 6
                  ),
                ),
              );
            },
          );
        },
      ),
      // Task 5: "Add Note" button
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => _navigateToDetail(null), // Pass null for new note
      ),
    );
  }
}