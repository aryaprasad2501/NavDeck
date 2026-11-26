import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _storageSummary = 'Calculating...';
  bool _isWorking = false;

  @override
  void initState() {
    super.initState();
    _calculateStorageUsage();
  }

  Future<void> _calculateStorageUsage() async {
    final appState = context.read<AppState>();
    final baseDir = await appState.packageService.getAppStorageDir();
    int totalBytes = 0;
    int fileCount = 0;
    if (await baseDir.exists()) {
      await for (final entity in baseDir.list(recursive: true)) {
        if (entity is File) {
          totalBytes += await entity.length();
          fileCount++;
        }
      }
    }
    final kb = (totalBytes / 1024).toStringAsFixed(1);
    if (!mounted) return;
    setState(() {
      _storageSummary = '$fileCount asset/archive file(s) • $kb KB in app-private storage';
    });
  }

  Future<void> _createAndExportFullBackup() async {
    setState(() => _isWorking = true);
    try {
      final appState = context.read<AppState>();
      final bytes = await appState.packageService.createFullBackupArchive(
        appState.repository,
      );
      final baseDir = await appState.packageService.getAppStorageDir();
      final backupsDir = Directory(p.join(baseDir.path, 'backups'));
      if (!await backupsDir.exists()) {
        await backupsDir.create(recursive: true);
      }
      final fileName =
          'navdeck_backup_${DateTime.now().millisecondsSinceEpoch}.zip';
      final outFile = File(p.join(backupsDir.path, fileName));
      await outFile.writeAsBytes(bytes, flush: true);

      await _calculateStorageUsage();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Backup saved to ${outFile.path}'),
          action: SnackBarAction(
            label: 'Share',
            onPressed: () {
              SharePlus.instance.share(
                ShareParams(files: [XFile(outFile.path)], text: 'NavDeck Study Backup'),
              );
            },
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isWorking = false);
    }
  }

  Future<void> _restoreFromBackupFile() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['zip', 'navdeck'],
      withData: true,
    );
    if (res == null || res.files.isEmpty) return;
    final file = res.files.first;
    Uint8List? bytes = file.bytes;
    if (bytes == null && file.path != null) {
      bytes = await File(file.path!).readAsBytes();
    }
    if (bytes == null || !mounted) return;

    setState(() => _isWorking = true);
    try {
      final appState = context.read<AppState>();
      await appState.packageService.restoreFullBackupArchive(
        bytes,
        appState.repository,
      );
      await appState.refreshAll();
      await _calculateStorageUsage();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Backup restored! All question banks, rounds, and tags are active.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Restore failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _isWorking = false);
    }
  }

  Future<void> _confirmResetProgress() async {
    bool alsoClearTags = false;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Reset Study Progress?'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'This will reset all chapters back to Round 1 and clear solved round statuses and active practice sessions.\n\nYour imported question banks, subjects, chapters, and questions will NOT be deleted.',
                  ),
                  const SizedBox(height: 12),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: alsoClearTags,
                    onChanged: (v) => setDialogState(() => alsoClearTags = v ?? false),
                    title: const Text(
                      'Also clear Doubts, Revision & Bookmarks tags',
                      style: TextStyle(fontSize: 13.5),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Confirm Reset'),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed == true && mounted) {
      final appState = context.read<AppState>();
      await appState.repository.resetStudyProgress(clearTags: alsoClearTags);
      await appState.refreshAll();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Study progress has been reset to Round 1.')),
      );
    }
  }

  Future<void> _cleanTemporaryExports() async {
    final appState = context.read<AppState>();
    final baseDir = await appState.packageService.getAppStorageDir();
    final exportsDir = Directory(p.join(baseDir.path, 'exports'));
    if (await exportsDir.exists()) {
      await exportsDir.delete(recursive: true);
    }
    await _calculateStorageUsage();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Temporary exported files cleared.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          // 1. Theme Preference
          const Text(
            'Appearance',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Theme Preference',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<ThemeMode>(
                    segments: const [
                      ButtonSegment(
                        value: ThemeMode.system,
                        icon: Icon(Icons.brightness_auto_rounded, size: 18),
                        label: Text('System'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.light,
                        icon: Icon(Icons.light_mode_rounded, size: 18),
                        label: Text('Warm Cream'),
                      ),
                      ButtonSegment(
                        value: ThemeMode.dark,
                        icon: Icon(Icons.dark_mode_rounded, size: 18),
                        label: Text('Calm Dark'),
                      ),
                    ],
                    selected: {appState.themeMode},
                    onSelectionChanged: (set) {
                      if (set.isNotEmpty) {
                        appState.setThemeMode(set.first);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 2. Backup, Restore & Export
          const Text(
            'Offline Backup & Restore',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.backup_outlined, color: NavDeckColors.mutedRose),
                  title: const Text(
                    'Create Full Backup Archive',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Saves all question banks, diagrams, tags, and round progress into a local ZIP archive',
                  ),
                  trailing: _isWorking
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: _isWorking ? null : _createAndExportFullBackup,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_rounded, color: NavDeckColors.sageGreen),
                  title: const Text(
                    'Restore Backup Archive',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Restore question banks, assets, and study history from a NavDeck backup file',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: _isWorking ? null : _restoreFromBackupFile,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 3. Storage & Study Controls
          const Text(
            'Storage & Study Controls',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.folder_special_outlined, color: NavDeckColors.calmBlue),
                  title: const Text(
                    'Local App-Private Storage',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(_storageSummary),
                  trailing: TextButton(
                    onPressed: _cleanTemporaryExports,
                    child: const Text('Clean Cache'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.filter_alt_off_outlined, color: NavDeckColors.lavender),
                  title: const Text(
                    'Clear Practice Setup Filters',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'Reset selected subjects, chapters, difficulty, and question type filters to default',
                  ),
                  onTap: () {
                    appState.resetSetupFilter();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Practice setup filters cleared.')),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.restart_alt_rounded, color: Colors.red.shade600),
                  title: Text(
                    'Reset Study Progress',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.red.shade700,
                    ),
                  ),
                  subtitle: const Text(
                    'Reset solved rounds and sessions with explicit confirmation',
                  ),
                  onTap: _confirmResetProgress,
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 4. About NavDeck
          const Text(
            'About',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  NavDeckLogoIcon(size: 46),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NavDeck v1.0.0',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Your questions. Your practice.\nOffline-first personal study deck built for Navya (com.navdeck.study).',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: NavDeckColors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
