import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'store.dart';

const tools = MethodChannel('medha/tools');

class TasksPage extends StatefulWidget {
  const TasksPage(this.store, {super.key});
  final Store store;
  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final input = TextEditingController();
  List<Map<String, Object?>> tasks = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final rows = await widget.store.db.query('tasks', orderBy: 'done, id');
    if (mounted) setState(() => tasks = rows);
  }

  Future<void> add() async {
    final title = input.text.trim();
    if (title.isEmpty) return;
    input.clear();
    await widget.store.db.insert('tasks', {'title': title, 'done': 0});
    await load();
  }

  Future<void> calendar(String title) async {
    try {
      await tools.invokeMethod('calendar', title);
    } on PlatformException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('${e.message}')));
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Daily planner')),
        body: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                  controller: input,
                  onSubmitted: (_) => add(),
                  decoration: InputDecoration(
                      hintText: 'New task',
                      suffixIcon: IconButton(
                          icon: const Icon(Icons.add), onPressed: add))),
            ),
            Expanded(
              child: ListView(children: [
                for (final t in tasks)
                  CheckboxListTile(
                    controlAffinity: ListTileControlAffinity.leading,
                    value: t['done'] == 1,
                    title: Text(t['title'] as String),
                    onChanged: (v) async {
                      await widget.store.db.update(
                          'tasks', {'done': v! ? 1 : 0},
                          where: 'id = ?', whereArgs: [t['id']]);
                      await load();
                    },
                    secondary: Row(mainAxisSize: MainAxisSize.min, children: [
                      IconButton(
                          tooltip: 'Add to calendar',
                          icon: const Icon(Icons.event),
                          onPressed: () => calendar(t['title'] as String)),
                      IconButton(
                          tooltip: 'Delete',
                          icon: const Icon(Icons.delete),
                          onPressed: () async {
                            await widget.store.db.delete('tasks',
                                where: 'id = ?', whereArgs: [t['id']]);
                            await load();
                          }),
                    ]),
                  ),
              ]),
            ),
          ]),
        ),
      );
}
