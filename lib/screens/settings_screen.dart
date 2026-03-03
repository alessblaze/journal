import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _buildSectionHeader(context, 'Appearance'),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.brightness_auto),
                      title: const Text('System Theme'),
                      trailing: themeProvider.themeMode == ThemeMode.system
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => themeProvider.setThemeMode(ThemeMode.system),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.light_mode),
                      title: const Text('Light Theme'),
                      trailing: themeProvider.themeMode == ThemeMode.light
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => themeProvider.setThemeMode(ThemeMode.light),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.dark_mode),
                      title: const Text('Dark Theme'),
                      trailing: themeProvider.themeMode == ThemeMode.dark
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => themeProvider.setThemeMode(ThemeMode.dark),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionHeader(context, 'Layout View'),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.grid_view_rounded),
                      title: const Text('Masonry Grid'),
                      trailing: themeProvider.viewMode == 'Grid'
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => themeProvider.setViewMode('Grid'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.view_list_rounded),
                      title: const Text('Metro List'),
                      trailing: themeProvider.viewMode == 'Metro'
                          ? Icon(Icons.check_circle, color: Theme.of(context).colorScheme.primary)
                          : const Icon(Icons.circle_outlined),
                      onTap: () => themeProvider.setViewMode('Metro'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionHeader(context, 'Accent Color'),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      Colors.teal,
                      Colors.blue,
                      Colors.indigo,
                      Colors.deepPurple,
                      Colors.pink,
                      Colors.red,
                      Colors.orange,
                      Colors.green,
                    ].map((color) => _buildColorButton(context, themeProvider, color)).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              Center(
                child: Text(
                  'Made with Love by Aless.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                        fontStyle: FontStyle.italic,
                      ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildColorButton(BuildContext context, ThemeProvider provider, Color color) {
    final isSelected = provider.seedColor.toARGB32() == color.toARGB32();

    return GestureDetector(
      onTap: () => provider.setSeedColor(color),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: isSelected ? Border.all(color: Theme.of(context).colorScheme.onSurface, width: 3) : null,
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: color.withValues(alpha: 0.4),
                blurRadius: 8,
                spreadRadius: 2,
              )
          ],
        ),
        child: isSelected
            ? const Icon(
                Icons.check,
                color: Colors.white,
              )
            : null,
      ),
    );
  }
}
