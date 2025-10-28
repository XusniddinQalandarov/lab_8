import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class Task9Screen extends StatefulWidget {
  @override
  _Task9ScreenState createState() => _Task9ScreenState();
}

class _Task9ScreenState extends State<Task9Screen> {
  final TextEditingController _fileController = TextEditingController();
  String _fileContents = "No data read yet.";
  final String _fileName = "user_data.txt";

  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/$_fileName');
  }

  Future<void> _writeData() async {
    final file = await _localFile;
    await file.writeAsString(_fileController.text);
    _fileController.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved to $_fileName')),
    );
    _readFile(); // Read back to confirm
  }

  Future<void> _readFile() async {
    try {
      final file = await _localFile;
      String contents = await file.readAsString();
      setState(() {
        _fileContents = contents;
      });
    } catch (e) {
      setState(() {
        _fileContents = "File not found or empty.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 9: File Storage")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _fileController,
              decoration: InputDecoration(labelText: "Enter text to save to file"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _writeData,
                  child: Text("Write to File"),
                ),
                ElevatedButton(
                  onPressed: _readFile,
                  child: Text("Read from File"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text("File Contents:", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(top: 8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: SingleChildScrollView(
                  child: Text(_fileContents),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}