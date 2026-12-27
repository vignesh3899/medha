import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'tasks_page.dart';

class ToolsPage extends StatefulWidget {
  const ToolsPage({super.key});
  @override
  State<ToolsPage> createState() => _ToolsPageState();
}

class _ToolsPageState extends State<ToolsPage> {
  final query = TextEditingController();
  List<Widget> output = [];

  Future<void> run(Future<List<Widget>> Function() job) async {
    List<Widget> rows;
    try {
      rows = await job();
    } on PlatformException catch (e) {
      rows = [ListTile(title: Text('${e.message}'))];
    }
    if (mounted) setState(() => output = rows);
  }

  Future<List<Widget>> events() async {
    final list = await tools.invokeListMethod<Map>('events') ?? [];
    return [
      if (list.isEmpty) const ListTile(title: Text('No events in the next 7 days')),
      for (final e in list)
        ListTile(
          leading: const Icon(Icons.event),
          title: Text('${e['title'] ?? '(no title)'}'),
          subtitle: Text(DateTime.fromMillisecondsSinceEpoch(e['at'] as int)
              .toString()
              .substring(0, 16)),
          onTap: () => tools.invokeMethod('openEvent', e['id']),
        ),
    ];
  }

  Future<List<Widget>> files() async {
    final list = await tools.invokeListMethod<String>('searchFolder', query.text.trim()) ?? [];
    return [
      if (list.isEmpty) const ListTile(title: Text('No matching files')),
      for (final f in list) ListTile(title: Text(f)),
    ];
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Files and calendar')),
        body: ListView(padding: const EdgeInsets.all(12), children: [
          TextField(
              controller: query,
              decoration: const InputDecoration(labelText: 'Word to find in names or contents')),
          Wrap(spacing: 8, children: [
            FilledButton(onPressed: () => run(files), child: const Text('Search a folder')),
            FilledButton(onPressed: () => run(events), child: const Text('My calendar')),
          ]),
          ...output,
        ]),
      );
}
