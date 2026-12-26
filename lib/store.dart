import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Store {
  Store._(this.db);
  final Database db;

  static Future<Store> open() async {
    final db = await openDatabase(
      join(await getDatabasesPath(), 'nexus.db'),
      version: 1,
      onConfigure: (d) => d.execute('PRAGMA foreign_keys = ON'),
      onOpen: (d) async {
        await d.execute('CREATE TABLE IF NOT EXISTS '
            'memory(id INTEGER PRIMARY KEY, content TEXT NOT NULL)');
        await d.execute('CREATE TABLE IF NOT EXISTS tasks('
            'id INTEGER PRIMARY KEY, title TEXT NOT NULL, done INTEGER)');
      },
      onCreate: (d, _) async {
        await d.execute('CREATE TABLE conversations(id INTEGER PRIMARY KEY, '
            'title TEXT NOT NULL, created_at INTEGER, updated_at INTEGER)');
        await d.execute('CREATE TABLE messages(id INTEGER PRIMARY KEY, '
            'conversation_id INTEGER NOT NULL REFERENCES conversations(id) '
            'ON DELETE CASCADE, role TEXT, content TEXT, created_at INTEGER)');
        await d.execute(
            'CREATE INDEX idx_msg ON messages(conversation_id, id)');
      },
    );
    return Store._(db);
  }

  int get _now => DateTime.now().millisecondsSinceEpoch;

  Future<int> create(String firstText) {
    final t = firstText.trim();
    return db.insert('conversations', {
      'title': t.length > 40 ? '${t.substring(0, 40)}…' : t,
      'created_at': _now,
      'updated_at': _now,
    });
  }

  Future<List<Map<String, Object?>>> conversations([String q = '']) =>
      db.rawQuery(
          'SELECT * FROM conversations c WHERE ?1 = "" '
          'OR instr(lower(c.title), lower(?1)) > 0 '
          'OR EXISTS(SELECT 1 FROM messages m WHERE m.conversation_id = c.id '
          'AND instr(lower(m.content), lower(?1)) > 0) '
          'ORDER BY updated_at DESC',
          [q]);

  Future<List<Map<String, Object?>>> messages(int id) => db.query('messages',
      where: 'conversation_id = ?', whereArgs: [id], orderBy: 'id');

  Future<void> add(int id, String role, String content) async {
    await db.insert('messages', {
      'conversation_id': id,
      'role': role,
      'content': content,
      'created_at': _now,
    });
    await db.update('conversations', {'updated_at': _now},
        where: 'id = ?', whereArgs: [id]);
  }

  Future<void> rename(int id, String title) => db.update(
      'conversations', {'title': title}, where: 'id = ?', whereArgs: [id]);

  Future<void> delete(int id) =>
      db.delete('conversations', where: 'id = ?', whereArgs: [id]);
}
