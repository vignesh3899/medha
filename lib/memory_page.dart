import 'package:flutter/material.dart';
import 'store.dart';

/// Memory the user typed in themselves, plus data controls.
class MemoryPage extends StatefulWidget {
  const MemoryPage(this.store, {super.key});
  final Store store;
  @override
  State<MemoryPage> createState() => _MemoryPageState();
}

class _MemoryPageState extends State<MemoryPage> {
  List<Map<String, Object?>> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final rows = await widget.store.db.query('memory', orderBy: 'id');
    if (mounted) setState(() => items = rows);
  }

  Future<String?> ask(String title, [String? initial]) {
    final c = TextEditingController(text: initial);
    return showDialog<String>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(title),
        content: TextField(controller: c, maxLines: 3),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(d), child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(d, c.text.trim()),
              child: const Text('OK')),
        ],
      ),
    );
  }

  Future<void> save([Map<String, Object?>? item]) async {
    final text = await ask('Remember', item?['content'] as String?);
    if (text == null || text.isEmpty) return;
    if (item == null) {
      await widget.store.db.insert('memory', {'content': text});
    } else {
      await widget.store.db.update('memory', {'content': text},
          where: 'id = ?', whereArgs: [item['id']]);
    }
    await load();
  }

  Future<void> clearChats() async {
    final typed = await ask('Type DELETE to erase all chats');
    if (typed == 'DELETE') await widget.store.db.delete('conversations');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Memory and privacy')),
        floatingActionButton: FloatingActionButton(
            onPressed: save, child: const Icon(Icons.add)),
        body: ListView(children: [
          const ListTile(
              title: Text('Chats and memory are stored only in this app.')),
          ListTile(
              leading: const Icon(Icons.delete_forever),
              title: const Text('Clear all chat history'),
              onTap: clearChats),
          const Divider(),
          for (final m in items)
            ListTile(
              title: Text(m['content'] as String),
              onTap: () => save(m),
              trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await widget.store.db.delete('memory',
                        where: 'id = ?', whereArgs: [m['id']]);
                    await load();
                  }),
            ),
        ]),
      );
}
