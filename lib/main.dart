
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tasks_page.dart';
import 'theme.dart';
import 'settings_page.dart';
import 'tools_page.dart';
import 'channel_engine.dart';
import 'engine.dart';
import 'store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final store = await Store.open();
  final engine = ChannelEngine();

  await loadTheme(store.db);

  runApp(
    FutureBuilder<void>(
      future: engine.init(),
      builder: (_, snap) => ValueListenableBuilder(
        valueListenable: themeMode,
        builder: (_, mode, __) => MaterialApp(
          title: 'MEDHA',
          themeMode: mode,
          theme: medhaTheme(Brightness.light),
          darkTheme: medhaTheme(Brightness.dark),
          home: snap.connectionState == ConnectionState.done
              ? ChatPage(store, engine)
              : const SplashPage(),
        ),
      ),
    ),
  );
}

/// Hides Qwen's `<think>` block, including one still streaming.
String stripThinking(String s) {
  return s
      .replaceAll(
        RegExp(r'<think>.*?(</think>|$)', dotAll: true),
        '',
      )
      .trim();
}

/// Parses dates such as:
/// January 21st 2027
/// Jan 21, 2027
/// 21 January 2027
/// 21 Jan 2027
DateTime? parseCalendarDate(String text) {
  const months = <String, int>{
    'january': 1,
    'jan': 1,
    'february': 2,
    'feb': 2,
    'march': 3,
    'mar': 3,
    'april': 4,
    'apr': 4,
    'may': 5,
    'june': 6,
    'jun': 6,
    'july': 7,
    'jul': 7,
    'august': 8,
    'aug': 8,
    'september': 9,
    'sep': 9,
    'sept': 9,
    'october': 10,
    'oct': 10,
    'november': 11,
    'nov': 11,
    'december': 12,
    'dec': 12,
  };

  final monthPattern = months.keys.join('|');

  final patterns = [
    RegExp(
      '\\b($monthPattern)\\s+(\\d{1,2})(?:st|nd|rd|th)?'
      '(?:,?\\s+(\\d{4}))?\\b',
      caseSensitive: false,
    ),
    RegExp(
      '\\b(\\d{1,2})(?:st|nd|rd|th)?\\s+($monthPattern)'
      '(?:\\s+(\\d{4}))?\\b',
      caseSensitive: false,
    ),
  ];

  Match? match;
  var dayFirst = false;

  for (var i = 0; i < patterns.length; i++) {
    match = patterns[i].firstMatch(text);
    if (match != null) {
      dayFirst = i == 1;
      break;
    }
  }

  if (match == null) return null;

  final monthName = dayFirst
      ? match.group(2)!.toLowerCase()
      : match.group(1)!.toLowerCase();

  final day = int.parse(
    dayFirst ? match.group(1)! : match.group(2)!,
  );

  final yearText = match.group(3);
  final now = DateTime.now();

  var year = yearText != null ? int.parse(yearText) : now.year;

  var date = DateTime(year, months[monthName]!, day);

  // Reject invalid dates such as February 31.
  if (date.month != months[monthName] || date.day != day) {
    return null;
  }

  // If the year was omitted, use the next occurrence.
  if (yearText == null &&
      date.isBefore(DateTime(now.year, now.month, now.day))) {
    year++;
    date = DateTime(year, months[monthName]!, day);
  }

  return date;
}

/// Extracts an event title from a birthday or anniversary request.
String extractCalendarTitle(String text) {
  var title = text.trim();

  title = title.replaceFirst(
    RegExp(
      r'^(?:please\s+)?(?:add|create|put|schedule|set|save|remind)\s+',
      caseSensitive: false,
    ),
    '',
  );

  title = title.replaceFirst(
    RegExp(
      r'\s+(?:to|in)\s+(?:my\s+)?calendar\b.*$',
      caseSensitive: false,
    ),
    '',
  );

  title = title.replaceFirst(
    RegExp(r'\s+on\s+.*$', caseSensitive: false),
    '',
  );

  title = title.replaceAll(RegExp(r'[.!?,]+$'), '').trim();

  // Convert "birthday for Jadhu" to "Jadhu's birthday".
  final birthdayFor = RegExp(
    r'^birthday\s+for\s+(.+)$',
    caseSensitive: false,
  ).firstMatch(title);

  if (birthdayFor != null) {
    title = "${birthdayFor.group(1)!.trim()}'s birthday";
  }

  return title.trim();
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

  StreamSubscription<String>? reply;
  Completer<void>? done;

  List<Map<String, Object?>> chats = [];
  List<Map<String, Object?>> messages = [];

  // Stores the event title while MEDHA waits for a missing date.
  String? pendingCalendarTitle;

  void stop() {
    reply?.cancel();

    if (done?.isCompleted == false) {
      done!.complete();
    }
  }

  @override
  void initState() {
    super.initState();

    refresh();

    WidgetsBinding.instance.addPostFrameCallback(
      (_) => showUsageNotesOnce(context, widget.store),
    );
  }

  @override
  void dispose() {
    stop();
    input.dispose();
    super.dispose();
  }

  Future<void> attach() async {
    try {
      final text = await tools.invokeMethod<String>('pickText');

      if (text != null && mounted) {
        input.text = 'Summarise this file:\n$text';
      }
    } on PlatformException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${e.message}')),
        );
      }
    }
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
      pendingCalendarTitle = null;
    });

    refresh();
  }

  /// Handles birthday and anniversary requests directly through Android.
  ///
  /// This prevents Qwen from merely claiming that it created an event.
  Future<bool> handleCalendarRequest(
    String text,
    int conversationId,
  ) async {
    final lower = text.toLowerCase();

    String? title;
    DateTime? date;

    // A previous message may have asked the user for the date.
    if (pendingCalendarTitle != null) {
      date = parseCalendarDate(text);

      if (date != null) {
        title = pendingCalendarTitle;
        pendingCalendarTitle = null;
      } else {
        // Do not accidentally use an old request for an unrelated message.
        pendingCalendarTitle = null;
        return false;
      }
    } else {
      final isBirthday = lower.contains('birthday');
      final isAnniversary = lower.contains('anniversary');

      if (!isBirthday && !isAnniversary) {
        return false;
      }

      final isCalendarAction =
          RegExp(
            r'\b(add|put|create|schedule|set|save|remind)\b',
          ).hasMatch(lower);

      if (!isCalendarAction) {
        return false;
      }

      title = extractCalendarTitle(text);

      if (title.isEmpty) {
        title = isBirthday ? 'Birthday' : 'Anniversary';
      }

      date = parseCalendarDate(text);

      if (date == null) {
        pendingCalendarTitle = title;

        await widget.store.add(
          conversationId,
          'assistant',
          'What date should I use for $title?',
        );

        return true;
      }
    }

    final resolvedTitle = title;
    final resolvedDate = date;

    // Android all-day events use UTC midnight.
    final start = DateTime.utc(
      resolvedDate.year,
      resolvedDate.month,
      resolvedDate.day,
    );

    final end = start.add(const Duration(days: 1));

    try {
      // This calls the native Android implementation in Tools.kt.
      // The native method must return the inserted calendar event ID.
      final result = await tools.invokeMethod<Object?>(
        'createEvent',
        {
          'title': resolvedTitle,
          'startMillis': start.millisecondsSinceEpoch,
          'endMillis': end.millisecondsSinceEpoch,
          'allDay': true,
        },
      );

      // Do not claim success unless Android returns a valid event ID.
      if (result is! num || result <= 0) {
        throw PlatformException(
          code: 'INSERT_FAILED',
          message: 'Android did not confirm that the event was created.',
        );
      }

      final confirmation =
          'Done! $resolvedTitle has been added to your calendar '
          'for ${resolvedDate.day}/${resolvedDate.month}/${resolvedDate.year}.';

      await widget.store.add(
        conversationId,
        'assistant',
        confirmation,
      );
    } on PlatformException catch (e) {
      await widget.store.add(
        conversationId,
        'assistant',
        'I could not add $resolvedTitle to your calendar. '
            '${e.message ?? e.code}',
      );
    }

    return true;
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

      // Check calendar requests before sending anything to Qwen.
      final handled = await handleCalendarRequest(text, id);

      // Ordinary messages continue to use the local AI model.
      if (!handled && widget.engine.isReady) {
        final context = buildContext(
          await widget.store.messages(id),
        );

        final memory = await widget.store.db.query('memory');

        context.insertAll(0, [
          for (final r in memory)
            {
              'role': 'remember',
              'content': r['content'] as String,
            }
        ]);

        final finished = done = Completer<void>();

        partial = '';

        reply = widget.engine.generate(context).listen(
          (token) {
            if (mounted) {
              setState(() => partial += token);
            }
          },
          onError: finished.completeError,
          onDone: finished.complete,
          cancelOnError: true,
        );

        await finished.future;

        final answer = stripThinking(partial);

        if (answer.isNotEmpty) {
          await widget.store.add(id, 'assistant', answer);
        }
      } else if (!handled && !widget.engine.isReady) {
        await widget.store.add(
          id,
          'assistant',
          widget.engine.status,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      partial = '';
      busy = false;

      await refresh();

      if (mounted) {
        setState(() {});
      }
    }
  }

  /// Rename or delete a conversation.
  Future<void> edit(
    int id,
    String title, {
    required bool remove,
  }) async {
    final name = TextEditingController(text: title);

    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(remove ? 'Delete this chat?' : 'Rename chat'),
        content: remove ? Text(title) : TextField(controller: name),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(remove ? 'Delete' : 'Save'),
          ),
        ],
      ),
    );

    if (ok != true) {
      name.dispose();
      return;
    }

    if (remove) {
      await widget.store.delete(id);

      if (current == id) {
        current = null;
      }
    } else if (name.text.trim().isNotEmpty) {
      await widget.store.rename(id, name.text.trim());
    }

    name.dispose();
    await refresh();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('MEDHA'),
          actions: [
            IconButton(
              tooltip: 'Files and calendar',
              icon: const Icon(Icons.folder_open),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ToolsPage(),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Daily planner',
              icon: const Icon(Icons.checklist),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TasksPage(widget.store),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Settings',
              icon: const Icon(Icons.settings),
              onPressed: busy
                  ? null
                  : () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SettingsPage(widget.store),
                        ),
                      );

                      current = null;
                      messages = [];
                      pendingCalendarTitle = null;

                      await refresh();
                    },
            ),
            IconButton(
              tooltip: 'New chat',
              icon: const Icon(Icons.add_comment),
              onPressed: busy ? null : () => open(null),
            ),
          ],
        ),
        drawer: Drawer(
          child: SafeArea(
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    labelText: 'Search chats',
                    contentPadding: EdgeInsets.all(12),
                  ),
                  onChanged: (v) {
                    query = v;
                    refresh();
                  },
                ),
                Expanded(
                  child: ListView(
                    children: [
                      for (final c in chats)
                        ListTile(
                          title: Text(c['title'] as String),
                          subtitle: Text(
                            DateTime.fromMillisecondsSinceEpoch(
                              c['updated_at'] as int,
                            ).toString().substring(0, 16),
                          ),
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
                              c['id'] as int,
                              c['title'] as String,
                              remove: remove,
                            ),
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: false,
                                child: Text('Rename'),
                              ),
                              PopupMenuItem(
                                value: true,
                                child: Text('Delete'),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (!widget.engine.isReady)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(widget.engine.status),
                ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    if (messages.isEmpty && !busy) ...[
                      const SizedBox(height: 40),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: Image.asset(
                            'assets/logo.png',
                            width: 140,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        children: [
                          for (final p in const {
                            'Rewrite': 'Rewrite this politely: ',
                            'Summarise': 'Summarise this: ',
                            'Translate': 'Translate to Hindi: ',
                            'Troubleshoot': 'Help me fix this problem: ',
                          }.entries)
                            ActionChip(
                              label: Text(p.key),
                              onPressed: () => input.text = p.value,
                            ),
                        ],
                      ),
                    ],
                    if (busy) const LinearProgressIndicator(),
                    for (final m in messages)
                      Align(
                        alignment: m['role'] == 'user'
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Card(
                          color: m['role'] == 'user'
                              ? Theme.of(context)
                                  .colorScheme
                                  .primaryContainer
                              : null,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: SelectableText(
                              stripThinking(m['content'] as String),
                            ),
                          ),
                        ),
                      ),
                    if (partial.isNotEmpty)
                      Text(stripThinking(partial)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Attach text file',
                      onPressed: busy ? null : attach,
                      icon: const Icon(Icons.attach_file),
                    ),
                    Expanded(
                      child: TextField(
                        controller: input,
                        minLines: 1,
                        maxLines: 4,
                        decoration: const InputDecoration(
                          hintText: 'Message',
                        ),
                        onSubmitted: (_) {
                          if (!busy) send();
                        },
                      ),
                    ),
                    IconButton.filled(
                      onPressed: busy ? stop : send,
                      icon: Icon(
                        busy ? Icons.stop : Icons.send,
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
