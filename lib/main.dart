import 'package:flutter/material.dart';
import 'channel_engine.dart';
import 'engine.dart';
import 'memory_page.dart';
import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await Store.open();
  final engine = ChannelEngine();
  await engine.init();
  runApp(MaterialApp(
    title: 'MEDHA',
    theme: ThemeData(colorSchemeSeed: Colors.indigo),
    darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo, brightness: Brightness.dark),
    home: ChatPage(store, engine),
  ));
}

class ChatPage extends StatefulWidget {
  const ChatPage(this.store, this.engine, {super.key});
  final Store store;
  final AiEngine engine;
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final input = TextEditingController();
  int? current;
  String query = '';
  String partial = '';
  bool busy = false;
  List<Map<String, Object?>> chats = [], messages = [];

  @override
  void initState() {
    super.initState();
    refresh();
  }

  Future<void> refresh() async {
    final id = current;
    final c = await widget.store.conversations(query);
    final m = id == null
        ? <Map<String, Object?>>[]
        : await widget.store.messages(id);
    if (mounted && id == current) {
      setState(() {
        chats = c;
        messages = m;
      });
    }
  }

  void open(int? id) {
    setState(() {
      current = id;
      messages = [];
    });
    refresh();
  }

  Future<void> send() async {
    final text = input.text.trim();
    if (text.isEmpty || busy) return;
    setState(() => busy = true);
    input.clear();
    try {
      final id = current ??= await widget.store.create(text);
      await widget.store.add(id, 'user', text);
      await refresh();
      if (widget.engine.isReady) {
        final context = buildContext(await widget.store.messages(id));
        final memory = await widget.store.db.query('memory');
        context.insertAll(0, [
          for (final r in memory)
            {'role': 'remember', 'content': r['content'] as String}
        ]);
        await for (final token in widget.engine.generate(context)) {
          if (mounted) setState(() => partial += token);
        }
        await widget.store.add(id, 'assistant', partial);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      partial = '';
      busy = false;
      await refresh();
    }
  }

  /// Rename (text field) or delete (confirmation).
  Future<void> edit(int id, String title, {required bool remove}) async {
    final name = TextEditingController(text: title);
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(remove ? 'Delete this chat?' : 'Rename chat'),
        content: remove ? Text(title) : TextField(controller: name),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(remove ? 'Delete' : 'Save')),
        ],
      ),
    );
    if (ok != true) return;
    if (remove) {
      await widget.store.delete(id);
      if (current == id) current = null;
    } else if (name.text.trim().isNotEmpty) {
      await widget.store.rename(id, name.text.trim());
    }
    await refresh();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('MEDHA'), actions: [
          IconButton(
              tooltip: 'Memory and privacy',
              icon: const Icon(Icons.psychology),
              onPressed: busy
                  ? null
                  : () async {
                      await Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => MemoryPage(widget.store)));
                      current = null;
                      messages = [];
                      await refresh();
                    }),
          IconButton(
              tooltip: 'New chat',
              icon: const Icon(Icons.add_comment),
              onPressed: busy ? null : () => open(null)),
        ]),
        drawer: Drawer(
          child: SafeArea(
            child: Column(children: [
              TextField(
                decoration: const InputDecoration(
                    labelText: 'Search chats',
                    contentPadding: EdgeInsets.all(12)),
                onChanged: (v) {
                  query = v;
                  refresh();
                },
              ),
              Expanded(
                child: ListView(children: [
                  for (final c in chats)
                    ListTile(
                      title: Text(c['title'] as String),
                      subtitle: Text(DateTime.fromMillisecondsSinceEpoch(
                              c['updated_at'] as int)
                          .toString()
                          .substring(0, 16)),
                      selected: c['id'] == current,
                      onTap: busy
                          ? null
                          : () {
                              Navigator.pop(context);
                              open(c['id'] as int);
                            },
                      trailing: PopupMenuButton<bool>(
                        enabled: !busy,
                        onSelected: (remove) => edit(
                            c['id'] as int, c['title'] as String,
                            remove: remove),
                        itemBuilder: (_) => const [
                          PopupMenuItem(value: false, child: Text('Rename')),
                          PopupMenuItem(value: true, child: Text('Delete')),
                        ],
                      ),
                    ),
                ]),
              ),
            ]),
          ),
        ),
        body: SafeArea(
          child: Column(children: [
            if (!widget.engine.isReady)
              Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(widget.engine.status)),
            Expanded(
              child: ListView(padding: const EdgeInsets.all(12), children: [
                for (final m in messages)
                  Align(
                    alignment: m['role'] == 'user'
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Card(
                        child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: SelectableText(m['content'] as String))),
                  ),
                if (partial.isNotEmpty) Text(partial),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(children: [
                Expanded(
                    child: TextField(
                        controller: input,
                        minLines: 1,
                        maxLines: 4,
                        decoration:
                            const InputDecoration(hintText: 'Message'))),
                IconButton(
                    onPressed: busy ? null : send,
                    icon: const Icon(Icons.send)),
              ]),
            ),
          ]),
        ),
      );
}
