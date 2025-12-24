import '../models/reminder.dart';
import 'db_helper.dart';

class ReminderDb {
  final DbHelper _helper = DbHelper();

  Future<int> insert(Reminder r) async {
    final db = await _helper.database;
    return db.insert('reminders', r.toMap());
  }

  Future<List<Reminder>> getAll() async {
    final db = await _helper.database;
    final data = await db.query('reminders', orderBy: 'scheduledAt ASC');
    return data.map((e) => Reminder.fromMap(e)).toList();
  }

  Future<int> update(Reminder r) async {
    final db = await _helper.database;
    return db.update('reminders', r.toMap(), where: 'id = ?', whereArgs: [r.id]);
  }

  Future<int> delete(int id) async {
    final db = await _helper.database;
    return db.delete('reminders', where: 'id = ?', whereArgs: [id]);
  }
}
