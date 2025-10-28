import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../helpers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  static const routeName = '/settings';

  @override
  Widget build(BuildContext context) {
    // Use 'Consumer' to get the provider and rebuild on change
    return Consumer<ThemeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text("Settings (SharedPreferences)"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Task 3: Dark Mode Toggle
                SwitchListTile(
                  title: Text("Dark Mode"),
                  value: provider.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    provider.toggleTheme(value);
                  },
                ),
                Divider(),
                // Task 10: Font Size
                Text(
                  "Font Size: ${provider.fontSize.toStringAsFixed(0)}",
                  style: TextStyle(fontSize: 16),
                ),
                Slider(
                  value: provider.fontSize,
                  min: 12.0,
                  max: 24.0,
                  divisions: 6,
                  label: provider.fontSize.toStringAsFixed(0),
                  onChanged: (value) {
                    provider.setFontSize(value);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}