import 'package:flutter/material.dart';
import 'memory_page.dart';
import 'store.dart';
import 'tasks_page.dart';
import 'theme.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: violetBlack,
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Image.asset('assets/logo.png', width: 180),
            const SizedBox(height: 32),
            const CircularProgressIndicator(color: lavender),
            const SizedBox(height: 16),
            const Text('Preparing the AI model…\nThe first start can take a few minutes.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white)),
          ]),
        ),
      );
}

class SettingsPage extends StatelessWidget {
  const SettingsPage(this.store, {super.key});
  final Store store;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: ListView(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: ValueListenableBuilder(
              valueListenable: themeMode,
              builder: (_, mode, __) => SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(value: ThemeMode.system, label: Text('System')),
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                ],
                selected: {mode},
                onSelectionChanged: (s) => setTheme(s.first),
              ),
            ),
          ),
          ListTile(
              leading: const Icon(Icons.psychology),
              title: const Text('Memory and privacy'),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => MemoryPage(store)))),
          ListTile(
              leading: const Icon(Icons.monitor_heart),
              title: const Text('Diagnostics'),
              onTap: () async {
                final info = await tools.invokeMethod<String>('info');
                if (!context.mounted) return;
                showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                        title: const Text('Diagnostics'),
                        content: Text(info ?? '')));
              }),
          ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('How files and search work'),
              onTap: () => showUsageNotes(context)),
          ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About MEDHA'),
              onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'MEDHA',
                    applicationVersion: '0.1.0',
                    applicationIcon: Image.asset('assets/logo.png', width: 48),
                    children: const [
                      Text('A private offline assistant. Runs a Qwen3 model '
                          'on your phone with llama.cpp. AI answers can be wrong.')
                    ],
                  )),
        ]),
      );
}

const usageNotes = '• PDF and text files: attach to summarise. Only the first '
    '6000 characters are used. Scanned PDFs will not work.\n\n'
    '• Folder search: finds files by name, and also looks inside text files '
    'and PDFs under 5 MB. Scanned PDFs are not searched inside.\n\n'
    '• AI answers can be wrong. Check anything important.';

Future<void> showUsageNotes(BuildContext context) => showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Before you start'),
        content: const SingleChildScrollView(child: Text(usageNotes)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c), child: const Text('Got it')),
        ],
      ),
    );

/// Shows the notes once, on first use.
Future<void> showUsageNotesOnce(BuildContext context, Store store) async {
  final seen = await store.db.query('settings', where: "k = 'intro'");
  if (seen.isNotEmpty || !context.mounted) return;
  await showUsageNotes(context);
  await store.db.insert('settings', {'k': 'intro', 'v': 1});
}
