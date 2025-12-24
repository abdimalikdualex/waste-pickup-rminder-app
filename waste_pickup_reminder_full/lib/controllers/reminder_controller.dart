import 'package:flutter/material.dart';
import '../db/reminder_db.dart';
import '../models/reminder.dart';
import '../notifications/notification_service.dart';

class ReminderController extends ChangeNotifier {
  final ReminderDb _db = ReminderDb();
  final NotificationService _ns = NotificationService();

  List<Reminder> reminders = [];
  bool loading = false;

  ReminderController() {
    fetch();
  }

  Future<void> fetch() async {
    loading = true;
    notifyListeners();
    reminders = await _db.getAll();
    loading = false;
    notifyListeners();
  }

  Future<void> add(Reminder r) async {
    final id = await _db.insert(r);
    await _ns.schedule(id, r.scheduledAt, r.title, r.notes);
    await fetch();
  }

  Future<void> update(Reminder r) async {
    await _db.update(r);
    if (r.id != null) {
      await _ns.cancel(r.id!);
      await _ns.schedule(r.id!, r.scheduledAt, r.title, r.notes);
    }
    await fetch();
  }

  Future<void> remove(int id) async {
    await _db.delete(id);
    await _ns.cancel(id);
    await fetch();
  }

  Future<void> toggleDone(Reminder r) async {
    r.done = !r.done;
    await _db.update(r);
    await fetch();
  }
}
