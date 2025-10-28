import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Task1Screen extends StatefulWidget {
  @override
  _Task1ScreenState createState() => _Task1ScreenState();
}

class _Task1ScreenState extends State<Task1Screen> {
  final TextEditingController _controller = TextEditingController();
  String _savedUsername = "No username saved.";
  late SharedPreferences _prefs;

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  void _loadUsername() async {
    _prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedUsername = _prefs.getString('username') ?? "No username saved.";
    });
  }

  void _saveUsername() {
    _prefs.setString('username', _controller.text);
    setState(() {
      _savedUsername = _controller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task 1: Save Username")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(labelText: "Enter username"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveUsername,
              child: Text("Save"),
            ),
            SizedBox(height: 20),
            Text("Saved Username: $_savedUsername"),
          ],
        ),
      ),
    );
  }
}