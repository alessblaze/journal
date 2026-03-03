import 'package:flutter/material.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../providers/journal_provider.dart';
import '../providers/theme_provider.dart';
import 'entry_editor_screen.dart';
import 'settings_screen.dart';
import '../models/journal_entry.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Journal',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Consumer2<JournalProvider, ThemeProvider>(
        builder: (context, provider, themeProvider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.entries.isEmpty) {
            return _buildEmptyState(context);
          }

          if (themeProvider.viewMode == 'Metro') {
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(24.0, 16.0, 24.0, 96.0),
              itemCount: provider.entries.length,
              itemBuilder: (context, index) {
                final entry = provider.entries[index];
                
                // Determine if we need to show the date header
                bool showDate = true;
                if (index > 0) {
                  final prevEntry = provider.entries[index - 1];
                  final currentDateStr = DateFormat('dd MMM yyyy').format(entry.createdAt);
                  final prevDateStr = DateFormat('dd MMM yyyy').format(prevEntry.createdAt);
                  showDate = currentDateStr != prevDateStr;
                }

                return _MetroJournalEntryCard(
                  entry: entry,
                  showDate: showDate,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EntryEditorScreen(entry: entry),
                      ),
                    );
                  },
                );
              },
            );
          }

          // Group entries by date
          final crossAxisCount = MediaQuery.of(context).size.width > 600 ? 3 : 2;
          final Map<String, List<JournalEntry>> grouped = {};
          for (final entry in provider.entries) {
            final key = DateFormat('dd MMM yyyy').format(entry.createdAt);
            grouped.putIfAbsent(key, () => []).add(entry);
          }
          final dateKeys = grouped.keys.toList();

          return CustomScrollView(
            slivers: [
              for (final dateKey in dateKeys) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
                    child: Text(
                      dateKey.toUpperCase(),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  sliver: SliverMasonryGrid.count(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childCount: grouped[dateKey]!.length,
                    itemBuilder: (context, index) {
                      final entry = grouped[dateKey]![index];
                      return _JournalEntryCard(
                        entry: entry,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EntryEditorScreen(entry: entry),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
              const SliverToBoxAdapter(child: SizedBox(height: 96)),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const EntryEditorScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.format_quote_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Your journal is empty',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start capturing your thoughts and memories.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EntryEditorScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: const Text('Write First Entry'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JournalEntryCard extends StatelessWidget {
  final JournalEntry entry;
  final VoidCallback onTap;

  const _JournalEntryCard({required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('MMM d, yyyy').format(entry.createdAt);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (entry.imagePath != null)
              Image.file(
                File(entry.imagePath!),
                height: 120,
                fit: BoxFit.cover,
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      entry.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (entry.mood != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        entry.mood!,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (entry.content.isNotEmpty) ...[
                Text(
                  entry.content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        height: 1.5,
                      ),
                  maxLines: 6,
                  overflow: TextOverflow.fade,
                ),
                const SizedBox(height: 16),
              ],
              Text(
                dateStr,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
          ],
        ),
      ),
    );
  }
}

class _MetroJournalEntryCard extends StatelessWidget {
  final JournalEntry entry;
  final bool showDate;
  final VoidCallback onTap;

  const _MetroJournalEntryCard({
    required this.entry,
    required this.showDate,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat('dd  MMM').format(entry.createdAt).toUpperCase();
    final timeStr = DateFormat('jm').format(entry.createdAt); // e.g., 5:08 PM

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showDate) ...[
              if (entry != entry) const SizedBox(height: 16), // Extra padding for new days
              Text(
                dateStr,
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w100,
                      letterSpacing: -1.5,
                    ),
              ),
              const SizedBox(height: 16),
            ] else ...[
              const SizedBox(height: 8), // Small padding between articles of the same day
            ],
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Text(
                    entry.title,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (entry.mood != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      entry.mood!,
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
              ],
            ),
            if (entry.imagePath != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(entry.imagePath!),
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            if (entry.content.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                entry.content,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 8),
            Text(
              timeStr,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const SizedBox(width: 64),
                Expanded(
                  child: Divider(
                    height: 1,
                    thickness: 0.8,
                    color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(
                    Icons.favorite,
                    size: 10,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Expanded(
                  child: Divider(
                    height: 1,
                    thickness: 0.8,
                    color: Theme.of(context).dividerColor.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(width: 64),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
