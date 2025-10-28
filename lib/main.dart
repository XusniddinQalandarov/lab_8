import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'helpers/theme_provider.dart';
import 'screens/note_list_screen.dart';
import 'screens/note_detail_screen.dart';
import 'screens/settings_screen.dart';

import 'self_contained_tasks/task_1_username.dart';
import 'self_contained_tasks/task_2_counter.dart';
import 'self_contained_tasks/task_9_file_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Create provider and load preferences *before* running the app
  final themeProvider = ThemeProvider();
  await themeProvider.loadPreferences();

  runApp(
    ChangeNotifierProvider(
      create: (context) => themeProvider,
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Consumer widget rebuilds the MaterialApp when settings change
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return MaterialApp(
          title: 'Hybrid Storage App (Task 10)',
          theme: ThemeData.light().copyWith(
            textTheme: Theme.of(context).textTheme.apply(
                  fontSizeFactor: provider.fontSize / 16.0, // Apply font size
                ),
          ),
          darkTheme: ThemeData.dark().copyWith(
             textTheme: Theme.of(context).primaryTextTheme.apply(
                  fontSizeFactor: provider.fontSize / 16.0, // Apply font size
                ),
          ),
          themeMode: provider.themeMode, // Apply theme
          
          // --- Main App Home ---
          home: NoteListScreen(), // This is the home for the main app
          
          // --- For Testing Other Tasks ---
          // home: Task1Screen(),
          // home: Task2Screen(),
          // home: Task9Screen(),

          // --- Routes (Task 8) ---
          routes: {
            NoteDetailScreen.routeName: (context) => NoteDetailScreen(),
            SettingsScreen.routeName: (context) => SettingsScreen(),
          },
        );
      },
    );
  }
}